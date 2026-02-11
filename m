From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] systemd-language-server: pin lsprotocol and pygls
Date: Wed, 11 Feb 2026 11:10:07 +0000
Message-ID: <489386.patch.de01d2a4c741@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/de01d2a4c7416405f2ab44caf4f7935b2fb53f54
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sy/systemd-language-server/package.nix       | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-language-server/package.nix b/pkgs/by-name/sy/systemd-language-server/package.nix
index c0b4d6587375..f7b9fb1791c1 100644
--- a/pkgs/by-name/sy/systemd-language-server/package.nix
+++ b/pkgs/by-name/sy/systemd-language-server/package.nix
@@ -6,7 +6,15 @@
   pandoc,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      lsprotocol = self.lsprotocol_2023;
+      pygls = self.pygls_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication rec {
   pname = "systemd-language-server";
   version = "0.3.5";
   pyproject = true;
@@ -18,14 +26,14 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-QRd2mV4qRh4OfVJ2/5cOm3Wh8ydsLTG9Twp346DHjs0=";
   };
 
-  build-system = with python3Packages; [
+  build-system = with pythonPackages; [
     poetry-core
   ];
 
   pythonRelaxDeps = [
     "lxml"
   ];
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     lxml
     pygls
   ];
@@ -34,7 +42,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = [
     pandoc
-    python3Packages.pytestCheckHook
+    pythonPackages.pytestCheckHook
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
