From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.yoyo-migrations: migrate to pyproject
Date: Sun, 14 Jun 2026 12:41:48 +0000
Message-ID: <531647.patch.3dd35f36709b@nixpkgs.nixlore.dev>
In-Reply-To: <531647@nixpkgs.nixlore.dev>
References: <531647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531647/commits/3dd35f36709b1f3a44cdaee9a6562a85ddff241c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yoyo-migrations/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yoyo-migrations/default.nix b/pkgs/development/python-modules/yoyo-migrations/default.nix
index 8e22ddc8eb9e..97f9877ff48b 100644
--- a/pkgs/development/python-modules/yoyo-migrations/default.nix
+++ b/pkgs/development/python-modules/yoyo-migrations/default.nix
@@ -11,14 +11,16 @@
 buildPythonPackage rec {
   pname = "yoyo-migrations";
   version = "8.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ggYGoD4mLPHNT1niVsKPpEZCUiTVuCo9EnX9eBeFI+Q=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     importlib-metadata
     setuptools
     sqlparse
