From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] switch-to-configuration-ng: add support for soft-reboot
Date: Thu, 05 Mar 2026 13:20:37 +0000
Message-ID: <496888.patch.5d9757d2786e@nixpkgs.nixlore.dev>
In-Reply-To: <496888@nixpkgs.nixlore.dev>
References: <496888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496888/commits/5d9757d2786ed5f5fa2ca74b7c3fa5b725316e07
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
index ff7b8874a4c2..aef85432ddf5 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
@@ -6,7 +6,7 @@ use std::{
     cell::RefCell,
     collections::HashMap,
     io::{BufRead, Read, Write},
-    os::unix::{fs::PermissionsExt, process::CommandExt},
+    os::unix::{fs::{self, PermissionsExt}, process::CommandExt},
     path::{Path, PathBuf},
     rc::Rc,
     str::FromStr,
@@ -1094,6 +1094,12 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
     }
 
     if *action == Action::Boot {
+        let next_system = Path::new("/run/next-system");
+        if next_system.exists() || next_system.is_symlink() {
+            std::fs::remove_file(next_system).context("Failed to remove old /run/next-system")?;
+        }
+        fs::symlink(&toplevel, next_system).context("Failed to link /run/next-system to toplevel")?;
+
         std::process::exit(0);
     }
 
