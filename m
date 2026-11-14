From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lil-pwny: 2.0.0 -> 3.2.0
Date: Sat, 14 Nov 2026 10:54:36 +0000
Message-ID: <588075.patch.527bbfe3c37c@nixpkgs.nixlore.dev>
In-Reply-To: <588075@nixpkgs.nixlore.dev>
References: <588075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588075/commits/527bbfe3c37cd9d89c823660acd73cceed4c7c72
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/PaperMtn/lil-pwny/blob/3.2.0/CHANGELOG.md
---
 pkgs/by-name/li/lil-pwny/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lil-pwny/package.nix b/pkgs/by-name/li/lil-pwny/package.nix
index 944edcbb568a..619f04e27179 100644
--- a/pkgs/by-name/li/lil-pwny/package.nix
+++ b/pkgs/by-name/li/lil-pwny/package.nix
@@ -6,17 +6,23 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "lil-pwny";
-  version = "2.0.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PaperMtn";
     repo = "lil-pwny";
     tag = finalAttrs.version;
-    hash = "sha256-EE6+PQTmvAv5EvxI9QR/dQcPby13BBk66KSc7XDNAZA=";
+    hash = "sha256-6FV2GwoksH8vhOEV4qnjHDZmr8QqBK934DFv3FwAKKc=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3.pkgs; [ poetry-core ];
+
+  dependencies = with python3.pkgs; [
+    charset-normalizer
+    colorama
+    pycryptodome
+  ];
 
   # Project has no test
   doCheck = false;
@@ -27,10 +33,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Offline auditing of Active Directory passwords";
-    mainProgram = "lil-pwny";
     homepage = "https://github.com/PaperMtn/lil-pwny";
     changelog = "https://github.com/PaperMtn/lil-pwny/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "lil-pwny";
   };
 })
