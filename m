From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] switch-to-configuration-ng: do not consider units from `systemd.packages` migration candidates
Date: Sat, 16 May 2026 21:11:28 +0000
Message-ID: <521094.patch.34220a7d09b7@nixpkgs.nixlore.dev>
In-Reply-To: <521094@nixpkgs.nixlore.dev>
References: <521094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521094/commits/34220a7d09b7df4382acf9532eff7d8d325a5d52
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dbus-broker` is partially installed via `systemd.packages`, i.e. a
fragment of the unit ends up in
`/run/current-system/sw/shared/systemd/user`.

This causes an unwanted restart of the user's dbus-broker and
subsequently multiple runs of `nixos-activation.service`.

ZHF #516381

Failing Hydra build: https://hydra.nixos.org/build/328796755
---
 .../sw/switch-to-configuration-ng/src/main.rs   | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index a6879cece260..4763ac1d5400 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -169,6 +169,15 @@ impl UnitScope {
         })
     }
 
+    /// Absolute path to the currently-active unit directory for units installed via
+    /// `systemd.packages`.
+    fn units_from_pkgs_dir(&self) -> &'static Path {
+        Path::new(match self {
+            UnitScope::System => "/run/current-system/sw/share/systemd/system",
+            UnitScope::User => "/run/current-system/sw/share/systemd/user",
+        })
+    }
+
     /// Directory where unit action lists are persisted for
     /// resume-after-interrupt. The user scope uses XDG_RUNTIME_DIR so the
     /// unprivileged child can write to it.
@@ -1350,6 +1359,10 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
         .current_dir()
         .to_str()
         .expect("scope dir is valid UTF-8");
+    let fragment_prefix_packages = scope
+        .units_from_pkgs_dir()
+        .to_str()
+        .expect("units_from_pkgs_dir is valid UTF-8");
 
     // Units that are currently running from a non-/etc location (typically
     // ~/.config/systemd/user, i.e. home-manager) but that the new NixOS
@@ -1363,7 +1376,9 @@ fn do_user_switch(parent_exe: String) -> anyhow::Result<()> {
             !unit_state
                 .proxy
                 .get("org.freedesktop.systemd1.Unit", "FragmentPath")
-                .map(|p: String| p.starts_with(fragment_prefix))
+                .map(|p: String| {
+                    p.starts_with(fragment_prefix) || p.starts_with(fragment_prefix_packages)
+                })
                 .unwrap_or(false)
         })
         .map(|(unit, _)| unit.clone())
