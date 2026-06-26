From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xstatic-bootstrap: migrate to pyproject
Date: Fri, 26 Jun 2026 03:58:52 +0000
Message-ID: <535468.patch.5cd7f2b26762@nixpkgs.nixlore.dev>
In-Reply-To: <535468@nixpkgs.nixlore.dev>
References: <535468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535468/commits/5cd7f2b26762513536fa81bd70e29c6197347093
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/xstatic-bootstrap/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-bootstrap/default.nix b/pkgs/development/python-modules/xstatic-bootstrap/default.nix
index 1e1933d4412f..3dc2d826dde9 100644
--- a/pkgs/development/python-modules/xstatic-bootstrap/default.nix
+++ b/pkgs/development/python-modules/xstatic-bootstrap/default.nix
@@ -2,12 +2,13 @@
   buildPythonPackage,
   lib,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "xstatic-bootstrap";
   version = "5.3.8.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "xstatic_bootstrap";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     hash = "sha256-BPXMlbvlQ40ehR0GxMoa1/hL02oJtN5aH1S1JOhQaFk=";
   };
 
+  build-system = [ setuptools ];
+
   # no tests implemented
   doCheck = false;
 
