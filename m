From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openstack-rs: 0.13.7 -> 0.14.0
Date: Wed, 04 Nov 2026 17:24:09 +0000
Message-ID: <583248.patch.114dfa13bcc6@nixpkgs.nixlore.dev>
In-Reply-To: <583248@nixpkgs.nixlore.dev>
References: <583248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583248/commits/114dfa13bcc613ffb63fa091162a858e7f27da9a
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openstack-rs/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openstack-rs/package.nix b/pkgs/by-name/op/openstack-rs/package.nix
index ac70940ea08b..2549fc190fa9 100644
--- a/pkgs/by-name/op/openstack-rs/package.nix
+++ b/pkgs/by-name/op/openstack-rs/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openstack-rs";
-  version = "0.13.7";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "gtema";
     repo = "openstack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cpx35OT/x/2XJD4RzaWX/yKM4nwBgl6/gVrEtgyljEI=";
+    hash = "sha256-L0JRa3OjHa9Ira783Ef05qKE24a84nvOZ7VBjrH9nZs=";
   };
 
-  cargoHash = "sha256-LwN+7LkE/nFbiUlcSjQRxIg0BtO4XLuf/wPS1Vdvx+M=";
+  cargoHash = "sha256-PNp83X4AoOFEdHfw35LRfJ6WRzZn3xS0MxVi/qRBl4M=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -36,6 +36,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cacert
   ];
 
+  preBuild = ''
+    # Needed to write data during tests
+    export HOME=$(mktemp -d)
+  '';
+
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
   nativeInstallCheckInputs = [ versionCheckHook ];
