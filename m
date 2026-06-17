From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] python3Packages.lacme: 1.0.5 -> 1.2.1
Date: Wed, 17 Jun 2026 10:04:21 +0000
Message-ID: <532604.patch.0f68570330d5@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/0f68570330d5ce97380c7f38752c268b8b4ef406
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lacme/default.nix          | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/lacme/default.nix b/pkgs/development/python-modules/lacme/default.nix
index 33175d951059..ec42db7c4187 100644
--- a/pkgs/development/python-modules/lacme/default.nix
+++ b/pkgs/development/python-modules/lacme/default.nix
@@ -4,34 +4,29 @@
   fetchPypi,
   hatchling,
   cryptography,
-  acme,
-  httpx,
+  httpx2,
+  idna,
 }:
 
 buildPythonPackage rec {
   pname = "lacme";
-  version = "1.0.5";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1375hprc5fy9lr0crg84y2nd03rp9z8zpmzpk8k1r7wah1kbgkf1";
+    hash = "sha256-FPWcjkt/QRS8fwVbd7FjToOl6xHnyZ/2zEiu2VP12Qw=";
   };
 
   build-system = [ hatchling ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "hatchling>=1.29" "hatchling>=1.28"
-  '';
-
   dependencies = [
     cryptography
-    acme
-    httpx
+    httpx2
+    idna
   ];
 
-  doCheck = false;
+  pythonImportsCheck = [ "lacme" ];
 
   meta = {
     description = "A lightweight ACME client for Python";
