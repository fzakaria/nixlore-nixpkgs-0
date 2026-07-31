From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python-pskc: 1.4 -> 1.4-unstable-2026-07-18
Date: Fri, 31 Jul 2026 21:48:30 +0000
Message-ID: <547907.patch.662085ded26b@nixpkgs.nixlore.dev>
In-Reply-To: <547907@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907/commits/662085ded26bcc2832ff2380c9f145b3ac5cc635
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is to include a fix which makes python-pskc not break with
signxml 5.1.0.
---
 .../python-modules/python-pskc/default.nix      | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-pskc/default.nix b/pkgs/development/python-modules/python-pskc/default.nix
index e6a5b308a1a8..b6a63e78047f 100644
--- a/pkgs/development/python-modules/python-pskc/default.nix
+++ b/pkgs/development/python-modules/python-pskc/default.nix
@@ -10,18 +10,19 @@
   python-dateutil,
   setuptools,
   signxml,
+  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "python-pskc";
-  version = "1.4";
+  version = "1.4-unstable-2026-07-18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arthurdejong";
     repo = "python-pskc";
-    tag = version;
-    hash = "sha256-WBpS0EJA4arAn7O47ZHq3sBOd9D4tjYZKIi24xX5Hvs=";
+    rev = "6bcd0274db24467f7c9c410b31461228f70d6620";
+    hash = "sha256-0Pf803akJdTTCeMYC0/CwZNMySYQReFNbt69nl24AII=";
   };
 
   build-system = [
@@ -49,6 +50,16 @@ buildPythonPackage rec {
     export TZ=Europe/Amsterdam
   '';
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Assert difference between tzinfo=tzutc() and tzinfo=tzlocal()
+    "tests/test_draft_ietf_keyprov_pskc_02.doctest::test_draft_ietf_keyprov_pskc_02.doctest"
+    "tests/test_draft_keyprov.doctest::test_draft_keyprov.doctest"
+    "tests/test_feitian.doctest::test_feitian.doctest"
+    "tests/test_misc.doctest::test_misc.doctest"
+    "tests/test_rfc6030.doctest::test_rfc6030.doctest"
+    "tests/test_yubico.doctest::test_yubico.doctest"
+  ];
+
   pythonImportsCheck = [ "pskc" ];
 
   meta = {
