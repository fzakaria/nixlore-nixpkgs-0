From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpgp-card-tools: 0.11.13 -> 0.11.15
Date: Thu, 12 Nov 2026 00:18:03 +0000
Message-ID: <586975.patch.759790bb802f@nixpkgs.nixlore.dev>
In-Reply-To: <586975@nixpkgs.nixlore.dev>
References: <586975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586975/commits/759790bb802fb02810508dbb5e6ba72aa033cf04
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openpgp-card-tools/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
index 16f0792df559..125782d9c7ff 100644
--- a/pkgs/by-name/op/openpgp-card-tools/package.nix
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -8,21 +8,22 @@
   pcsclite,
   dbus,
   testers,
+  nix-update-script,
   openpgp-card-tools,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openpgp-card-tools";
-  version = "0.11.13";
+  version = "0.11.15";
 
   src = fetchFromCodeberg {
     owner = "openpgp-card";
     repo = "openpgp-card-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1O0MI74aqVcbL1c+PL1a8f/t8pc2LIlQwL5IPFTihdk=";
+    hash = "sha256-4Cw0IvTuwxXwetwyZXQ8Y7oAgO0oI5pFQ5J5iaZZ1tc=";
   };
 
-  cargoHash = "sha256-uoZ3V9j1dJsGTq1t1aYqMlWB2D2ZW+enDgXQCb4NzFE=";
+  cargoHash = "sha256-cqR48O/Vy0k7tfUYHKdhBwCTpIGDP0v/9k9N2LrTFww=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests.version = testers.testVersion {
       package = openpgp-card-tools;
     };
+    updateScript = nix-update-script { };
   };
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
