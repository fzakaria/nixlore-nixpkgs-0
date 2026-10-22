From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.virtualenv: 21.6.1 -> 21.14.12
Date: Thu, 22 Oct 2026 06:46:48 +0000
Message-ID: <577206.patch.02df2798df31@nixpkgs.nixlore.dev>
In-Reply-To: <577206@nixpkgs.nixlore.dev>
References: <577206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577206/commits/02df2798df31afdd17ba0db2c4ddfc7440fa29b4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/virtualenv/blob/21.14.12/docs/changelog.rst
---
 .../python-modules/virtualenv/default.nix           | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index fb5d18fd3b94..54c024f52ed4 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -18,16 +18,21 @@
 
 buildPythonPackage rec {
   pname = "virtualenv";
-  version = "21.6.1";
+  version = "21.14.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "virtualenv";
     tag = version;
-    hash = "sha256-8LOmA1Mhfqbl3hsGZa8tQutjfjEVeDlpOKyVut5rDVI=";
+    hash = "sha256-Lkjhcs1Bj/ObaTyqVL2wGUvwxTkzL0pX8Ii5hSHdrSA=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/unit/activation/test_bash.py \
+      --replace-fail '"/bin/bash"' '_BASH'
+  '';
+
   build-system = [
     hatch-vcs
     hatchling
@@ -57,6 +62,10 @@ buildPythonPackage rec {
   disabledTests = [
     # Network access
     "test_seed_link_via_app_data"
+    # Assumes FHS paths
+    "test_bash_relocation_rejects_sourced_wrapper"
+    # chmod fails in sandbox
+    "test_app_data_setgid_keeps_group_write"
   ]
   ++ lib.optionals isPyPy [
     # encoding problems
