From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.foreign-env: 0-unstable-2020-02-09 -> 0-unstable-2023-08-23
Date: Thu, 01 Jan 2026 10:20:47 +0000
Message-ID: <475850.patch.d654eb4b1495@nixpkgs.nixlore.dev>
In-Reply-To: <475850@nixpkgs.nixlore.dev>
References: <475850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475850/commits/d654eb4b149501b817da7c2a4210e27bbcbc4cbf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit abc0fe3fa48fe373163f2c1068bf289a895a1c25)
---
 .../fish/plugins/foreign-env/default.nix      | 22 ++++++++----------
 .../suppress-harmless-warnings.patch          | 23 -------------------
 2 files changed, 9 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/shells/fish/plugins/foreign-env/suppress-harmless-warnings.patch

diff --git a/pkgs/shells/fish/plugins/foreign-env/default.nix b/pkgs/shells/fish/plugins/foreign-env/default.nix
index fe1713f991e0..287009acce4d 100644
--- a/pkgs/shells/fish/plugins/foreign-env/default.nix
+++ b/pkgs/shells/fish/plugins/foreign-env/default.nix
@@ -1,36 +1,32 @@
 {
+  bash,
   lib,
   buildFishPlugin,
   fetchFromGitHub,
-  gnused,
-  bash,
-  coreutils,
 }:
 
 buildFishPlugin {
   pname = "foreign-env";
-  version = "0-unstable-2020-02-09";
+  version = "0-unstable-2023-08-23";
 
   src = fetchFromGitHub {
     owner = "oh-my-fish";
     repo = "plugin-foreign-env";
-    rev = "dddd9213272a0ab848d474d0cbde12ad034e65bc";
-    sha256 = "00xqlyl3lffc5l0viin1nyp819wf81fncqyz87jx8ljjdhilmgbs";
+    rev = "7f0cf099ae1e1e4ab38f46350ed6757d54471de7";
+    hash = "sha256-4+k5rSoxkTtYFh/lEjhRkVYa2S4KEzJ/IJbyJl+rJjQ=";
   };
 
-  patches = [ ./suppress-harmless-warnings.patch ];
-
   preInstall = ''
-    sed -e "s|sed|${gnused}/bin/sed|" \
-        -e "s|bash|${bash}/bin/bash|" \
-        -e "s|\| tr|\| ${coreutils}/bin/tr|" \
-        -i functions/*
+    sed -i -e "s|bash|${lib.getExe bash}|" functions/fenv.main.fish
   '';
 
   meta = {
     description = "Foreign environment interface for Fish shell";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jgillich ];
+    maintainers = with lib.maintainers; [
+      jgillich
+      prince213
+    ];
     platforms = with lib.platforms; unix;
   };
 }
diff --git a/pkgs/shells/fish/plugins/foreign-env/suppress-harmless-warnings.patch b/pkgs/shells/fish/plugins/foreign-env/suppress-harmless-warnings.patch
deleted file mode 100644
index 6eed35152120..000000000000
--- a/pkgs/shells/fish/plugins/foreign-env/suppress-harmless-warnings.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/functions/fenv.apply.fish b/functions/fenv.apply.fish
-index 34a25e3..3d94135 100644
---- a/functions/fenv.apply.fish
-+++ b/functions/fenv.apply.fish
-@@ -27,11 +27,17 @@ function fenv.apply
-     for variable in $variables
-         set key (echo $variable | sed 's/=.*//')
-         set value (echo $variable | sed 's/[^=]*=//')
-+        set ignore PATH _
- 
-         if test "$key" = 'PATH'
-           set value (echo $value | tr ':' '\n')
-         end
- 
--        set -g -x $key $value
-+        if contains $key $ignore
-+          set -g -x $key $value 2>/dev/null
-+        else
-+          set -g -x $key $value
-+        end
-+
-     end
- end
