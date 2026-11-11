From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.jsonschema-rs: fix build with system libraries
Date: Wed, 11 Nov 2026 20:48:31 +0000
Message-ID: <586901.patch.656940478a67@nixpkgs.nixlore.dev>
In-Reply-To: <586901@nixpkgs.nixlore.dev>
References: <586901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586901/commits/656940478a67ae5c7a4e617377b39f000755f6ac
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonschema-rs/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/jsonschema-rs/default.nix b/pkgs/development/python-modules/jsonschema-rs/default.nix
index e735ec66a3bd..2e21819dd572 100644
--- a/pkgs/development/python-modules/jsonschema-rs/default.nix
+++ b/pkgs/development/python-modules/jsonschema-rs/default.nix
@@ -7,6 +7,8 @@
   nix-update-script,
   pytestCheckHook,
   rustPlatform,
+  pkg-config,
+  aws-lc,
 }:
 
 buildPythonPackage rec {
@@ -30,6 +32,11 @@ buildPythonPackage rec {
   nativeBuildInputs = with rustPlatform; [
     cargoSetupHook
     maturinBuildHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
   ];
 
   nativeCheckInputs = [
