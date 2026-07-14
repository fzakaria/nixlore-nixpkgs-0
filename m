From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.lazr-delegate: broken with setuptools>=82
Date: Tue, 14 Jul 2026 15:38:33 +0000
Message-ID: <541843.patch.97ee6f39d2c6@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/97ee6f39d2c65ed3169f36601ad94c7b340e6aa1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazr-delegates/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/lazr-delegates/default.nix b/pkgs/development/python-modules/lazr-delegates/default.nix
index a2a922b8ddf2..f24362b36539 100644
--- a/pkgs/development/python-modules/lazr-delegates/default.nix
+++ b/pkgs/development/python-modules/lazr-delegates/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage rec {
   pythonNamespaces = [ "lazr" ];
 
   meta = {
+    broken = lib.versionAtLeast setuptools.version "82"; # pkg_resources at runtime
     description = "Easily write objects that delegate behavior";
     homepage = "https://launchpad.net/lazr.delegates";
     changelog = "https://git.launchpad.net/lazr.delegates/tree/NEWS.rst?h=${version}";
