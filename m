From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] retroarch-bare: use writeText instead of runCommand
Date: Mon, 23 Mar 2026 16:17:17 +0000
Message-ID: <502702.patch.321ebc05c087@nixpkgs.nixlore.dev>
In-Reply-To: <502702@nixpkgs.nixlore.dev>
References: <502702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502702/commits/321ebc05c087f70bb8d40b1088fe117abea01a44
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix |  4 ++--
 pkgs/by-name/re/retroarch-bare/wrapper.nix | 14 ++++----------
 2 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 6e957a924503..bc6c5cc4adc3 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -44,7 +44,7 @@
   retroarch-assets,
   retroarch-bare,
   retroarch-joypad-autoconfig,
-  runCommand,
+  writeText,
   symlinkJoin,
   # params
   enableNvidiaCgToolkit ? false,
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
           libretro
           makeBinaryWrapper
           retroarch-bare
-          runCommand
+          writeText
           symlinkJoin
           cores
           ;
diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index 526930006bb8..8e19952f9e42 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -3,22 +3,16 @@
   libretro,
   makeBinaryWrapper,
   retroarch-bare,
-  runCommand,
+  writeText,
   symlinkJoin,
   cores ? [ ],
   settings ? { },
 }:
 
 let
-  settingsPath =
-    runCommand "declarative-retroarch.cfg"
-      {
-        value = lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings);
-        __structuredAttrs = true;
-      }
-      ''
-        printf "%s" "$value" > "$out"
-      '';
+  settingsPath = writeText "declarative-retroarch.cfg" (
+    lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings)
+  );
 
   # All cores should be located in the same path after symlinkJoin,
   # but let's be safe here
