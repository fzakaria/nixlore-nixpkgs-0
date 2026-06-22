From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.waybackpy: migrate to pyproject
Date: Mon, 22 Jun 2026 16:03:45 +0000
Message-ID: <534290.patch.14f12d1b32fc@nixpkgs.nixlore.dev>
In-Reply-To: <534290@nixpkgs.nixlore.dev>
References: <534290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534290/commits/14f12d1b32fc6dbaa266984dc086d85620596daa
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/waybackpy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/waybackpy/default.nix b/pkgs/development/python-modules/waybackpy/default.nix
index bbac0d042879..6b8924e0d4e3 100644
--- a/pkgs/development/python-modules/waybackpy/default.nix
+++ b/pkgs/development/python-modules/waybackpy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   click,
   urllib3,
   requests,
@@ -10,13 +11,15 @@
 buildPythonPackage rec {
   pname = "waybackpy";
   version = "3.0.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-SXo3F1arp2ROt62g69TtsVy4xTvBNMyXO/AjoSyv+D8=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     click
     urllib3
