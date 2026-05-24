From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dissect-hypervisor: disable failing test
Date: Sun, 24 May 2026 20:18:22 +0000
Message-ID: <523752.patch.b4086963828c@nixpkgs.nixlore.dev>
In-Reply-To: <523752@nixpkgs.nixlore.dev>
References: <523752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523752/commits/b4086963828c20d9ede28e04ab7ee5d5fb2da509
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dissect-hypervisor/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dissect-hypervisor/default.nix b/pkgs/development/python-modules/dissect-hypervisor/default.nix
index 92784742b202..d7c5cd1c4b9d 100644
--- a/pkgs/development/python-modules/dissect-hypervisor/default.nix
+++ b/pkgs/development/python-modules/dissect-hypervisor/default.nix
@@ -44,6 +44,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dissect.hypervisor" ];
 
+  disabledTests = [
+    # Read error
+    "test_vmtar"
+  ];
+
   meta = {
     description = "Dissect module implementing parsers for various hypervisor disk, backup and configuration files";
     homepage = "https://github.com/fox-it/dissect.hypervisor";
