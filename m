From: "Yusuf Bham" <git@fiftysix.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: add check for active user service manager
Date: Sun, 18 Oct 2026 20:40:38 +0000
Message-ID: <575744.patch.be8ff15c1d82@nixpkgs.nixlore.dev>
In-Reply-To: <575744@nixpkgs.nixlore.dev>
References: <575744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575744/commits/be8ff15c1d8290a9d47f07d7e7e10b483478735d
X-GitHub-Login: fifty-six
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, switch-to-configuration-ng lists the currently
running users, then tries to reload the user service manager
for each. While this is usually fine, it fails in the case of user
sessions that don't have the `user` [class][0], *or* use a "lighter"
user class[^0]. A "nice" example for this (I hit it) is [`run0`][1][^1].
`run0` uses "user-early-light", which *does* cause `GetUsers` to then
list `root`, as it then has a session, but user-early-light's session
doesn't start the user service manager.

The fix is just to check for the service manager explicitly.

[0]: https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.login1.html#:~:text=Class%20encodes
[1]: https://github.com/systemd/systemd/blob/ac33190d1f66e870d511827cbed3ebeee2d704c2/src/run/run.c#L1174-L1176

[^0]: If you look at [0] you'll see the docs for what classes there are,
which is missing the "lighter" user sessions I've described, but if you
go try it with run0 set to have the session on, you'll see it.

```
# busctl get-property org.freedesktop.login1 /org/freedesktop/login1/session/_344 org.freedesktop.login1.Session Class
s "user-early-light"
```

[^1]: run0 as-is in nixpkgs doesn't do this, since it doesn't have
startSession = true, which is actually a mismatch from upstream. Stock
run0 behavior on other distros will do this though, or you can test with
startSession = true.
---
 .../sw/switch-to-configuration-ng/src/main.rs | 65 +++++++++++--------
 1 file changed, 38 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index e242ee56c796..91397beba9ee 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -6,7 +6,7 @@ use std::{
     cell::RefCell,
     collections::HashMap,
     io::{BufRead, Read, Write},
-    os::unix::fs::{MetadataExt, PermissionsExt},
+    os::unix::fs::{PermissionsExt},
     os::unix::process::CommandExt,
     path::{Path, PathBuf},
     rc::Rc,
@@ -2385,32 +2385,43 @@ won't take effect until you reboot the system.
             exit_code = 4;
         }
         Ok(users) => {
-            for (uid, name, _user_dbus_path) in users {
-                // Derive GID and runtime path from the filesystem instead of querying
-                // logind via D-Bus, which races against logind's async GC of user
-                // objects (list_users snapshot → Properties::get hits UnknownObject).
-                // /run/user/<uid> exists iff the user manager is active (BindsTo= on
-                // user@.service), so stat() is an atomic, race-free liveness check.
-                let runtime_path = PathBuf::from(format!("/run/user/{uid}"));
-                let metadata = match std::fs::metadata(&runtime_path) {
-                    Ok(m) => m,
-                    Err(err) if err.kind() == std::io::ErrorKind::NotFound => {
-                        eprintln!(
-                            "skipping user {name}: {} not found \
-                             (user manager not running)",
-                            runtime_path.display()
-                        );
-                        continue;
-                    }
-                    Err(err) => {
-                        eprintln!(
-                            "warning: failed to stat {} for user {name}; \
-                             skipping: {err}",
-                            runtime_path.display()
-                        );
-                        exit_code = 4;
-                        continue;
+            for (uid, name, user_dbus_path) in users {
+                let get_user_info = || -> Result<Option<(u32, String)>, dbus::Error> {
+                    let proxy = dbus_conn.with_proxy(
+                        "org.freedesktop.login1",
+                        &user_dbus_path,
+                        Duration::from_millis(5000),
+                    );
+
+                    let service_name: String = proxy.get("org.freedesktop.login1.User", "Service")?;
+
+                    // If we can't get the associated service unit, then the user doesn't
+                    // have an active user session manager, so we can skip it. We don't
+                    // actually have to check if this is active, because if user@${UID}
+                    // isn't, then GetUnit fails with it being "unloaded".
+                    if systemd.get_unit(&service_name).is_err() {
+                        eprintln!("skipping user {name}: (user manager not running)");
+                        return Ok(None);
                     }
+
+                    let gid: u32 = proxy.get("org.freedesktop.login1.User", "GID")?;
+
+                    let runtime_path: String = proxy.get("org.freedesktop.login1.User", "RuntimePath")?;
+
+                    Ok(Some((gid, runtime_path)))
+                };
+
+                let (gid, runtime_path) = match get_user_info() {
+                    Ok(Some((gid, runtime_path))) => (gid, runtime_path),
+                    // The user doesn't have a running service manager
+                    Ok(None) => continue,
+                    // User was gc'd by the time we got to it, so just skip it.
+                    // This happens for short-living system users for like an ssh (forgejo, etc.)
+                    Err(e) if e.name() == Some("org.freedesktop.DBus.Error.UnknownObject") => {
+                        continue
+                    },
+                    Err(e) => return Err(anyhow::Error::new(e))
+                        .with_context(|| format!("getting user info for {name}"))
                 };
 
                 eprintln!("reloading user units for {name}...");
@@ -2421,7 +2432,7 @@ won't take effect until you reboot the system.
                 log::debug!("Performing user switch for {name}");
                 let status = std::process::Command::new(&myself)
                     .uid(uid)
-                    .gid(metadata.gid())
+                    .gid(gid)
                     .env_clear()
                     .env("XDG_RUNTIME_DIR", runtime_path)
                     .env("__NIXOS_SWITCH_TO_CONFIGURATION_PARENT_EXE", &myself)
