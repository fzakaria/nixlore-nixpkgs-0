From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyhumps: revert PR breaking the tests
Date: Mon, 02 Mar 2026 21:08:35 +0000
Message-ID: <495963.patch.d3f25ffbe3f7@nixpkgs.nixlore.dev>
In-Reply-To: <495963@nixpkgs.nixlore.dev>
References: <495963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495963/commits/d3f25ffbe3f722172e25db49a9535fba27d95458
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhumps/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pyhumps/default.nix b/pkgs/development/python-modules/pyhumps/default.nix
index d4dcb867a3b9..578f5d3c586c 100644
--- a/pkgs/development/python-modules/pyhumps/default.nix
+++ b/pkgs/development/python-modules/pyhumps/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   poetry-core,
   pytestCheckHook,
+  fetchpatch2,
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,15 @@ buildPythonPackage rec {
   version = "3.9.0";
   pyproject = true;
 
+  patches = [
+    (fetchpatch2 {
+      name = "revert_decamelize_ignore_numeric_characters.patch";
+      revert = true;
+      url = "https://github.com/nficano/humps/commit/661828b8b3e6fac15236b14ffbdf038aef516d4c.patch";
+      hash = "sha256-5+ZKEqydN+SF2ihWUf7B8TBY2DK7xFIU/WRDS3+pD0k=";
+    })
+  ];
+
   src = fetchFromGitHub {
     owner = "nficano";
     repo = "humps";
