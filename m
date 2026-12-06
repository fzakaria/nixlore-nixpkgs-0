From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/53] python3Packages.safetensors: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:54 +0000
Message-ID: <598188.patch.db64bb9a726a@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/db64bb9a726ab8d3a148542a9cb4b0ebb01532a4
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safetensors/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index 8e88ba6a37c1..557ea891dd2a 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -24,6 +24,7 @@
 
   # tests
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -122,6 +123,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "safetensors" ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     homepage = "https://github.com/safetensors/safetensors";
     description = "Fast (zero-copy) and safe (unlike pickle) format for storing tensors";
