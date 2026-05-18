From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-client: fix build with bcrypt 72-byte limit
Date: Mon, 18 May 2026 14:06:50 +0000
Message-ID: <521592.patch.27627b0c6607@nixpkgs.nixlore.dev>
In-Reply-To: <521592@nixpkgs.nixlore.dev>
References: <521592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521592/commits/27627b0c6607ab98858ce799162262aa61c1b219
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proton-client/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/proton-client/default.nix b/pkgs/development/python-modules/proton-client/default.nix
index 748b50129472..9db10662aa28 100644
--- a/pkgs/development/python-modules/proton-client/default.nix
+++ b/pkgs/development/python-modules/proton-client/default.nix
@@ -46,6 +46,10 @@ buildPythonPackage rec {
   disabledTests = [
     #ValueError: Invalid modulus
     "test_modulus_verification"
+    # bcrypt 5.0 rejects test fixture password longer than 72 bytes
+    "test_compute_v"
+    "test_generate_v"
+    "test_srp"
   ];
 
   pythonImportsCheck = [ "proton" ];
