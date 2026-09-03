From: "poach3r" <poacherGoneWild@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] me3: fix game launches failing to exec steam-run
Date: Thu, 03 Sep 2026 19:06:58 +0000
Message-ID: <559621.patch.337396ea1b80@nixpkgs.nixlore.dev>
In-Reply-To: <559621@nixpkgs.nixlore.dev>
References: <559621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559621/commits/337396ea1b805bd4519889109bce48a5bae88ed5
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/me3/steam-run.patch | 40 ++++++++++++++++++++++++++---
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/me3/steam-run.patch b/pkgs/by-name/me/me3/steam-run.patch
index d9586417afd1..3f3560825f01 100644
--- a/pkgs/by-name/me/me3/steam-run.patch
+++ b/pkgs/by-name/me/me3/steam-run.patch
@@ -1,6 +1,24 @@
---- a/crates/cli/src/commands/launch/strategy/compat_tool.rs
-+++ b/crates/cli/src/commands/launch/strategy/compat_tool.rs
-@@ -260,10 +260,10 @@
+--- a/crates/cli/src/commands/launch/strategy/compat_tool.rs    2026-09-03 14:05:16.759188723 -0400
++++ b/crates/cli/src/commands/launch/strategy/compat_tool.rs    2026-09-03 14:06:00.351497967 -0400
+@@ -206,17 +206,6 @@
+         command.env("STEAM_COMPAT_DATA_PATH", prefix_path);
+         command.env("STEAM_COMPAT_APP_ID", app_id.to_string());
+ 
+-        let mut ld_preload = steam
+-            .path()
+-            .join("ubuntu12_64/gameoverlayrenderer.so")
+-            .into_os_string();
+-
+-        if let Some(existing_ld_preload) = std::env::var_os("LD_PRELOAD") {
+-            ld_preload.push(" ");
+-            ld_preload.push(&existing_ld_preload);
+-        }
+-
+-        command.env("LD_PRELOAD", ld_preload);
+         Ok(())
+     }
+ }
+@@ -279,10 +268,23 @@
              tool = parent_tool;
          }
  
@@ -8,10 +26,24 @@
 -            args.pop_front()
 -                .ok_or_eyre("Compat Tool produced invalid command")?,
 -        );
-+        let program = args.pop_front()
++        let mut ld_preload = OsString::from("LD_PRELOAD=");
++        ld_preload.push(steam.path().join("ubuntu12_64/gameoverlayrenderer.so"));
++
++        if let Some(existing_ld_preload) = std::env::var_os("LD_PRELOAD") {
++            ld_preload.push(" ");
++            ld_preload.push(&existing_ld_preload);
++        }
++
++        let program = args
++            .pop_front()
 +            .ok_or_eyre("Compat Tool produced invalid command")?;
++
 +        let mut command = Command::new("@steamRun@");
++        command.env_remove("LD_PRELOAD");
++        command.arg("env");
++        command.arg(ld_preload);
 +        command.arg(program);
          command.args(args);
          command.arg(exe);
          command.arg("--");
+
