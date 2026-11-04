From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.rfc3161-client: fix build
Date: Wed, 04 Nov 2026 23:33:09 +0000
Message-ID: <583382.patch.f546e24096f6@nixpkgs.nixlore.dev>
In-Reply-To: <583382@nixpkgs.nixlore.dev>
References: <583382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583382/commits/f546e24096f6996aa2d37d4de908683801221459
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rfc3161-client/default.nix      | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rfc3161-client/default.nix b/pkgs/development/python-modules/rfc3161-client/default.nix
index f4c5f5251d0e..1ab8b0b58cde 100644
--- a/pkgs/development/python-modules/rfc3161-client/default.nix
+++ b/pkgs/development/python-modules/rfc3161-client/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   perl,
   cryptography,
+  openssl,
+  pkg-config,
   rustPlatform,
   pretend,
   pytestCheckHook,
@@ -26,22 +28,22 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-YCn/MDSDgrntbFZBJ9eQ5KM74fx7+r0aMdW3jOGJ5+w=";
   };
 
-  pythonRelaxDeps = [
-    "cryptography"
-  ];
-
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
-    perl
+  ];
+
+  buildInputs = [
+    openssl
   ];
 
   dependencies = [
     cryptography
-    pretend
   ];
 
   nativeCheckInputs = [
+    pretend
     pytestCheckHook
   ];
 
