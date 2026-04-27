From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] envio: 0.6.1 -> 0.7.0; add nix-update-script
Date: Mon, 27 Apr 2026 19:45:35 +0000
Message-ID: <514162.patch.edade6413541@nixpkgs.nixlore.dev>
In-Reply-To: <514162@nixpkgs.nixlore.dev>
References: <514162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514162/commits/edade6413541fdd45f9d68b06458513badf15438
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envio/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envio/package.nix b/pkgs/by-name/en/envio/package.nix
index 8c91879460f5..1e5edb2e598f 100644
--- a/pkgs/by-name/en/envio/package.nix
+++ b/pkgs/by-name/en/envio/package.nix
@@ -1,25 +1,28 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
   installShellFiles,
   gpgme,
+  dbus,
   libgpg-error,
   pkg-config,
   rustPlatform,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "envio";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "humblepenguinn";
     repo = "envio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-je0DBoBIayFK//Aija5bnO/2z+hxNWgVkwOgxMyq5s4=";
+    hash = "sha256-uiuJ3yFuU5S0e6SrD1C4tU5Ve/VBoGmyclbokESDZAw=";
   };
 
-  cargoHash = "sha256-stb5BZ77yBUjP6p3yfdgtN6fkE7wWU6A+sPAmc8YZD0=";
+  cargoHash = "sha256-eECjTnqjy38jA5kHddPaBZaZ/1ErHB7uQPbZYNFBcSU=";
 
   nativeBuildInputs = [
     pkg-config
@@ -29,12 +32,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libgpg-error
     gpgme
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
   ];
 
   postInstall = ''
     installManPage man/*.1
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/humblepenguinn/envio/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Modern and secure CLI tool for managing environment variables";
