From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradle_9: add riscv64-linux support
Date: Tue, 06 Oct 2026 09:51:24 +0000
Message-ID: <570825.patch.14e339c52234@nixpkgs.nixlore.dev>
In-Reply-To: <570825@nixpkgs.nixlore.dev>
References: <570825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570825/commits/14e339c52234a0636725b50abc0fef562b2efa41
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/gradle/default.nix    | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 69a80a81b7b0..f49d1a30afde 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -1,6 +1,7 @@
 {
   callPackage,
   stdenv,
+  fetchFromGitHub,
   gradle-native-platform ? null,
   jdk11,
   jdk17,
@@ -369,6 +370,21 @@ let
 
   # Calls the generated Gradle package with default arguments.
   mkGradle = args: callPackage (mkGradle' args) { };
+
+  # gradle 9 ships native-platform 0.22-milestone-29
+  # TODO: make this unconditional for all platforms
+  gradle-native-platform-m29 = gradle-native-platform.overrideAttrs (
+    finalAttrs: _: {
+      version = "0.22-milestone-29";
+      src = fetchFromGitHub {
+        owner = "gradle";
+        repo = "native-platform";
+        tag = finalAttrs.version;
+        hash = "sha256-HNVA6QDiPPKh0BQpCBjwiv4LNYxDySlqXcZjYC+FdFo=";
+      };
+      nativeVersionHash = "660c5614fbf4a5f2a75b1949f50a0caf5cd603558e7d8a26e50b933a0cfb79d1";
+    }
+  );
 in
 rec {
   # Keep these exposed (but not at toplevel) so users can call
@@ -385,6 +401,8 @@ rec {
     hash = "sha256-uv1c6c+uoPvM/chDmhrEL71M2cidyamIIo2KJjmljmw=";
     defaultJava = jdk25;
     updateScriptMajorVersion = "9";
+    extraNativePlatformJars =
+      if stdenv.hostPlatform.isRiscV64 then gradle-native-platform-m29 else null;
   };
   gradle_8 = mkGradle {
     version = "8.14.4";
