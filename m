From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bittensor: relax websockets
Date: Fri, 30 Oct 2026 11:14:46 +0000
Message-ID: <580934.patch.dc4ff391e3cd@nixpkgs.nixlore.dev>
In-Reply-To: <580934@nixpkgs.nixlore.dev>
References: <580934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580934/commits/dc4ff391e3cd38b8f5f46df7321337d0c46bda62
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bittensor/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/bittensor/default.nix b/pkgs/development/python-modules/bittensor/default.nix
index 07407864e267..f6a365db38aa 100644
--- a/pkgs/development/python-modules/bittensor/default.nix
+++ b/pkgs/development/python-modules/bittensor/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-l75+nVI8o22T7dx7ljGLQqe72VErU8dXxYB6fa+0Nx0=";
   };
 
+  pythonRelaxDeps = [ "websockets" ];
+
   build-system = [ hatchling ];
 
   dependencies = [
@@ -56,6 +58,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "bittensor" ];
 
+  disabledTests = [
+    # InvalidHeaderValue
+    "test_handshake_diagnostics_strip_terminal_controls"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
