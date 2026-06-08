From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.colanderalchemy: modernize
Date: Mon, 08 Jun 2026 12:55:30 +0000
Message-ID: <529518.patch.c603f557b9ae@nixpkgs.nixlore.dev>
In-Reply-To: <529518@nixpkgs.nixlore.dev>
References: <529518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529518/commits/c603f557b9aecd93e49d198da5b757e3b233861b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colanderalchemy/default.nix       | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/colanderalchemy/default.nix b/pkgs/development/python-modules/colanderalchemy/default.nix
index 8db61b9026db..daa9a5371ed2 100644
--- a/pkgs/development/python-modules/colanderalchemy/default.nix
+++ b/pkgs/development/python-modules/colanderalchemy/default.nix
@@ -7,15 +7,17 @@
   sqlalchemy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "colanderalchemy";
   version = "0.3.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "ColanderAlchemy";
-    sha256 = "006wcfch2skwvma9bq3l06dyjnz309pa75h1rviq7i4pd9g463bl";
+    hash = "sha256-dA1DXmqXxIPjzgGWo24C41vpmwF04JVU3XxqAZlj3AA=";
   };
 
   build-system = [ setuptools ];
@@ -28,9 +30,11 @@ buildPythonPackage rec {
   # Tests are not included in Pypi
   doCheck = false;
 
+  pythonImportsCheck = [ "colanderalchemy" ];
+
   meta = {
     description = "Autogenerate Colander schemas based on SQLAlchemy models";
     homepage = "https://github.com/stefanofontanelli/ColanderAlchemy";
     license = lib.licenses.mit;
   };
-}
+})
