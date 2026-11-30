From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-youtube: unpin flit-core
Date: Mon, 30 Nov 2026 21:15:26 +0000
Message-ID: <595798.patch.c68e5e5afa89@nixpkgs.nixlore.dev>
In-Reply-To: <595798@nixpkgs.nixlore.dev>
References: <595798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595798/commits/c68e5e5afa8941e23fa520b345c32d4eba7d39ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-youtube/default.nix  | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix b/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix
index 483039242df6..7709456a1815 100644
--- a/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-youtube/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.5.0";
   pyproject = true;
 
-  nativeBuildInputs = [ flit-core ];
-
   src = fetchFromGitHub {
     owner = "sphinx-contrib";
     repo = "youtube";
@@ -21,7 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-vzF1SC4fUIeR0OYesOq60eWjlX+N+YYA/h7mNfxWEtk=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.5,<4' flit_core
+  '';
+
+  build-system = [ flit-core ];
+
+  dependencies = [
     sphinx
     requests
   ];
