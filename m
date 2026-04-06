From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidndk-pkgs: add aarch64-darwin support
Date: Mon, 06 Apr 2026 15:25:17 +0000
Message-ID: <507296.patch.32d5424a4af4@nixpkgs.nixlore.dev>
In-Reply-To: <507296@nixpkgs.nixlore.dev>
References: <507296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507296/commits/32d5424a4af4ac6f6177ffb291066cb18ff4e36f
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidndk-pkgs/androidndk-pkgs.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 0a9c03872a23..0398ec748206 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -30,6 +30,14 @@ let
       x86_64-unknown-linux-gnu = {
         double = "linux-x86_64";
       };
+      arm64-apple-darwin = {
+        # the difference in `arm64` attribute vs `x86_64` double is purposeful.
+        # the Android NDK contains a single Universal 2 Darwin binary
+        # which supports arm64 and x86. The NDK was never updated to differentiate
+        # or unify architecture with its folder structure, so the binary supporting both architectures
+        # is stored under a single directory indicating `x86_64` despite also supporting darwin arm64.
+        double = "darwin-x86_64";
+      };
     }
     .${stdenv.buildPlatform.config} or fallback;
 
@@ -90,8 +98,8 @@ else
       inherit (androidndk) version;
       nativeBuildInputs = [
         makeWrapper
-        autoPatchelfHook
-      ];
+      ]
+      ++ lib.optionals stdenv.buildPlatform.isLinux [ autoPatchelfHook ];
       propagatedBuildInputs = [ androidndk ];
       passthru = {
         inherit targetPrefix;
@@ -103,7 +111,7 @@ else
       dontStrip = true;
       dontConfigure = true;
       dontPatch = true;
-      autoPatchelfIgnoreMissingDeps = true;
+      autoPatchelfIgnoreMissingDeps = stdenv.buildPlatform.isLinux;
       installPhase = ''
         # https://developer.android.com/ndk/guides/other_build_systems
         mkdir -p $out
