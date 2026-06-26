From: "Sebastian Kowalak" <sebastian@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hebbot: 2.1 -> 3.0
Date: Fri, 26 Jun 2026 09:19:51 +0000
Message-ID: <535558.patch.96db994082dd@nixpkgs.nixlore.dev>
In-Reply-To: <535558@nixpkgs.nixlore.dev>
References: <535558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535558/commits/96db994082dd3e87ecac2cf05b42cd702ce389e6
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hebbot/package.nix | 64 ++++++++++++++++--------------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/he/hebbot/package.nix b/pkgs/by-name/he/hebbot/package.nix
index fe4cc079fd7f..c294b4fd32ee 100644
--- a/pkgs/by-name/he/hebbot/package.nix
+++ b/pkgs/by-name/he/hebbot/package.nix
@@ -1,59 +1,65 @@
 {
   lib,
   fetchFromGitHub,
-  stdenv,
   rustPlatform,
   pkg-config,
-  cmake,
   openssl,
-  autoconf,
-  automake,
-  unstableGitUpdater,
+  runCommand,
   sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hebbot";
-  version = "2.1-unstable-2024-09-20";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "haecker-felix";
     repo = "hebbot";
-    rev = "4c7152a3ce88ecfbac06f823abd4fd849e0c30d1";
-    hash = "sha256-y+KpxiEzVAggFoPvTOy0IEmAo2V6mOpM0VzEScUOtsM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-log2h3mWSBQu1zjki6mMW7Lcph2dht0ksVkdacum0Jc=";
   };
 
-  cargoHash = "sha256-xRTl6Z6sn44yaEIFxG2vVKlbruDmOS2CdPZeVmWYOoA=";
+  cargoHash = "sha256-cfHD66uf6zIeml69VRGy9bjbdS3PkOfNBdTam5UCzso=";
 
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    autoconf
-    automake
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     openssl
+    sqlite
   ];
 
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-    NIX_CFLAGS_LINK = toString [
-      "-L${lib.getLib openssl}/lib"
-      "-L${lib.getLib sqlite}/lib"
-    ];
-  };
+  env.OPENSSL_NO_VENDOR = 1;
+
+  passthru.tests = {
+    startup = runCommand "hebbot-startup-test" { } ''
+      unset BOT_PASSWORD
+      export CONFIG_PATH="$TMPDIR/missing-config.toml"
+      export STORE_PATH="$TMPDIR/store.json"
 
-  passthru.updateScript = unstableGitUpdater { };
+      status=0
+      ${lib.getExe finalAttrs.finalPackage} > missing-config.log 2>&1 || status=$?
+      test "$status" -eq 101
+      grep -F "Unable to open file: $CONFIG_PATH (CONFIG_PATH)" missing-config.log
+
+      export CONFIG_PATH="${finalAttrs.src}/doc/example_config/config.toml"
+      status=0
+      ${lib.getExe finalAttrs.finalPackage} > missing-password.log 2>&1 || status=$?
+      test "$status" -eq 101
+      grep -F "BOT_PASSWORD env variable not specified" missing-password.log
+
+      touch "$out"
+    '';
+  };
 
   meta = {
-    description = "Matrix bot which can generate \"This Week in X\" like blog posts ";
+    description = "Matrix bot which can generate \"This Week in X\" like blog posts";
     homepage = "https://github.com/haecker-felix/hebbot";
-    changelog = "https://github.com/haecker-felix/hebbot/releases/tag/v2.1";
-    license = lib.licenses.agpl3Only;
+    changelog = "https://github.com/haecker-felix/hebbot/releases/tag/v${finalAttrs.src.tag}";
+    license = with lib.licenses; [ agpl3Only ];
     mainProgram = "hebbot";
-    maintainers = with lib.maintainers; [ a-kenji ];
+    maintainers = with lib.maintainers; [
+      a-kenji
+      skowalak
+    ];
   };
 })
