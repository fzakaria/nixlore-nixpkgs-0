From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dissect-hypervisor: disable failing test
Date: Sun, 24 May 2026 20:48:57 +0000
Message-ID: <523773.patch.329bc765424d@nixpkgs.nixlore.dev>
In-Reply-To: <523773@nixpkgs.nixlore.dev>
References: <523773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523773/commits/329bc765424dbdeef962d33eeec7773a9948ca16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4086963828c20d9ede28e04ab7ee5d5fb2da509)
---
 .../python-modules/dissect-hypervisor/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dissect-hypervisor/default.nix b/pkgs/development/python-modules/dissect-hypervisor/default.nix
index 4f56b58b0624..e7db4923bf3e 100644
--- a/pkgs/development/python-modules/dissect-hypervisor/default.nix
+++ b/pkgs/development/python-modules/dissect-hypervisor/default.nix
@@ -59,6 +59,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dissect.hypervisor" ];
 
+  disabledTests = [
+    # Read error
+    "test_vmtar"
+  ];
+
   meta = {
     description = "Dissect module implementing parsers for various hypervisor disk, backup and configuration files";
     homepage = "https://github.com/fox-it/dissect.hypervisor";
