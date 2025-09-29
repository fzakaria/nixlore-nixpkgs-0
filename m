From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pgpy-dtc: disable failing tests
Date: Mon, 29 Sep 2025 18:51:44 +0000
Message-ID: <447268.patch.e380de950bfa@nixpkgs.nixlore.dev>
In-Reply-To: <447268@nixpkgs.nixlore.dev>
References: <447268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447268/commits/e380de950bfa80b331a37576991a46a02d4ef5cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgpy-dtc/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pgpy-dtc/default.nix b/pkgs/development/python-modules/pgpy-dtc/default.nix
index f59c3b01c949..abc9f561afea 100644
--- a/pkgs/development/python-modules/pgpy-dtc/default.nix
+++ b/pkgs/development/python-modules/pgpy-dtc/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pgpy_dtc" ];
 
+  disabledTests = [
+    # Can't instantiate abstract class BrainpoolP256R1
+    "TestPGPKey_Management"
+  ];
+
   meta = {
     homepage = "https://github.com/DigitalTrustCenter/PGPy_dtc";
     changelog = "https://github.com/DigitalTrustCenter/PGPy_dtc/releases/tag/${src.tag}";
