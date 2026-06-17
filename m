From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.inkex: don't check metadata
Date: Wed, 17 Jun 2026 20:52:28 +0000
Message-ID: <532778.patch.6d8fcd0ed4ab@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/6d8fcd0ed4abf65053bb6fc06c50f1ba2850c13d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inkex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index e3633c2c536d..a65642f7d2ee 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -62,6 +62,9 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "inkex" ];
 
+  # The inkex version isn't update in tandem with inkscape
+  dontCheckPythonMetadata = true;
+
   nativeCheckInputs = [
     gobject-introspection
     pytestCheckHook
