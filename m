From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aigpy: migrate to pyproject
Date: Sat, 18 Jul 2026 10:45:04 +0000
Message-ID: <543190.patch.65adcd886269@nixpkgs.nixlore.dev>
In-Reply-To: <543190@nixpkgs.nixlore.dev>
References: <543190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543190/commits/65adcd8862690d1c864d0effad7ec4120ac4e05d
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aigpy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aigpy/default.nix b/pkgs/development/python-modules/aigpy/default.nix
index fb331e1633f4..1edd7c40b371 100644
--- a/pkgs/development/python-modules/aigpy/default.nix
+++ b/pkgs/development/python-modules/aigpy/default.nix
@@ -8,18 +8,21 @@
   prettytable,
   pycrypto,
   pydub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aigpy";
   version = "2022.7.8.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-1kQced6YdC/wvegqFVhZfej4+4aemGXvKysKjejP13w=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     mutagen
     requests
