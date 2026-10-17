From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openjdk: constrain platforms to bootstrap support
Date: Sat, 17 Oct 2026 02:15:58 +0000
Message-ID: <575087.patch.92ee267b9b38@nixpkgs.nixlore.dev>
In-Reply-To: <575087@nixpkgs.nixlore.dev>
References: <575087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575087/commits/92ee267b9b3856731bb3d9a3ed73c2a9e6ebc476
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exclude native platforms without a bootstrap JDK. Keep cross-build
targets independent of the bootstrap architecture.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 .../development/compilers/openjdk/generic.nix | 39 ++++++++++++-------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 8de868bb664b..b142f4868159 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -103,6 +103,22 @@ let
   atLeast23 = lib.versionAtLeast featureVersion "23";
   atLeast25 = lib.versionAtLeast featureVersion "25";
 
+  isNativeBuild = stdenv.buildPlatform == stdenv.hostPlatform;
+
+  supportedPlatforms = [
+    "i686-linux"
+    "x86_64-linux"
+    "aarch64-linux"
+  ]
+  ++ lib.optionals atLeast11 [
+    "armv7l-linux"
+    "armv6l-linux"
+    "powerpc64le-linux"
+  ]
+  ++ lib.optionals atLeast17 [
+    "riscv64-linux"
+  ];
+
   tagPrefix = if atLeast11 then "jdk-" else "jdk";
   version = lib.removePrefix "refs/tags/${tagPrefix}" source.src.rev;
   versionSplit = builtins.match (if atLeast11 then "(.+)+(.+)" else "(.+)-b(.+)") version;
@@ -613,19 +629,16 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     teams = [ lib.teams.java ];
     mainProgram = "java";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "aarch64-linux"
-    ]
-    ++ lib.optionals atLeast11 [
-      "armv7l-linux"
-      "armv6l-linux"
-      "powerpc64le-linux"
-    ]
-    ++ lib.optionals atLeast17 [
-      "riscv64-linux"
-    ];
+
+    # Cross builds only need a bootstrap JDK for the build platform.
+    platforms =
+      if isNativeBuild then
+        lib.intersectLists jdk-bootstrap.meta.platforms supportedPlatforms
+      else if lib.meta.availableOn stdenv.buildPlatform jdk-bootstrap then
+        supportedPlatforms
+      else
+        [ ];
+
     # OpenJDK 8 was broken for musl at 2024-01-17. Tracking issue:
     # https://github.com/NixOS/nixpkgs/issues/281618
     # error: ‘isnanf’ was not declared in this scope
