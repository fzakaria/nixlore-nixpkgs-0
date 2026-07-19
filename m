From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.casaconfig: mark doCheck to false
Date: Sun, 19 Jul 2026 01:04:12 +0000
Message-ID: <543377.patch.dd9047299d31@nixpkgs.nixlore.dev>
In-Reply-To: <543377@nixpkgs.nixlore.dev>
References: <543377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543377/commits/dd9047299d310a5ca314a8c9b7e8e2b2e0918084
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/casaconfig/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/casaconfig/default.nix b/pkgs/development/python-modules/casaconfig/default.nix
index 5b0040af4b1a..ffb729d80fdb 100644
--- a/pkgs/development/python-modules/casaconfig/default.nix
+++ b/pkgs/development/python-modules/casaconfig/default.nix
@@ -20,6 +20,10 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ certifi ];
 
+  pythonImportsCheck = [ "casaconfig" ];
+
+  doCheck = false; # test requires network
+
   meta = {
     description = "Reference data and converters for CASA operation";
     homepage = "https://casa.nrao.edu/";
