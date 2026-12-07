From: "Sibyl" <129029530+yebei199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnox: 1.42.1 -> 1.51.0
Date: Mon, 07 Dec 2026 03:34:04 +0000
Message-ID: <598577.patch.1f7b747a918a@nixpkgs.nixlore.dev>
In-Reply-To: <598577@nixpkgs.nixlore.dev>
References: <598577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598577/commits/1f7b747a918a34c83f21972320c2929bbd3e4503
X-GitHub-Login: yebei199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fn/fnox/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fn/fnox/package.nix b/pkgs/by-name/fn/fnox/package.nix
index 1750f9cc746c..cd907e29b3bf 100644
--- a/pkgs/by-name/fn/fnox/package.nix
+++ b/pkgs/by-name/fn/fnox/package.nix
@@ -11,13 +11,14 @@
   dbus,
   udev,
   cacert,
+  gitMinimal,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fnox";
-  version = "1.42.1";
+  version = "1.51.0";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -26,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "fnox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hsl0MYwRkZpixeeyWFB7MY9c93Z/FuHQqCWfG06C0go=";
+    hash = "sha256-rbv8yGCTKhWk1qIurnaGGNzkeMDYtk6DH1SRHJDWTnI=";
   };
 
-  cargoHash = "sha256-pqkwjWftAP8K7vEopAcPiauUro8XsEwHZS2DcPHgR9c=";
+  cargoHash = "sha256-ivzL0GCeZq7IMn3UCeGH296cZf3hwqeoFLEm9M2jveQ=";
 
   nativeBuildInputs = [
     perl
@@ -46,7 +47,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     udev
   ];
 
-  nativeCheckInputs = [ cacert ];
+  nativeCheckInputs = [
+    cacert
+    gitMinimal
+  ];
 
   env = {
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
