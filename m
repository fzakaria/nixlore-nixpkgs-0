From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] getmail6: run tests
Date: Wed, 28 Oct 2026 22:23:19 +0000
Message-ID: <580258.patch.99fba8fd1957@nixpkgs.nixlore.dev>
In-Reply-To: <580258@nixpkgs.nixlore.dev>
References: <580258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580258/commits/99fba8fd1957e00c9702507f15d1cdbf463ef349
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getmail6/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index a4ad9664fb8a..d4c204fa897f 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -3,6 +3,7 @@
   python3,
   fetchFromGitHub,
   versionCheckHook,
+  coreutils,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -32,8 +33,21 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # documentation installation; too bad it is counterproductive now
     sed -e '/datadir or prefix,/d' -i setup.py
     sed -e 's,/usr/bin/getmail,$(dirname $0)/getmail,' -i getmails
+
+    substituteInPlace test/test_mock_servers.py \
+      --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
   '';
 
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # incompatible with sandbox
+    "test_full_imap"
+    "test_imap_ssl_parameters"
+  ];
+
   meta = {
     description = "Program for retrieving mail";
     homepage = "https://getmail6.org";
