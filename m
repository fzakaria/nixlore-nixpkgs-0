From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyzotero: 1.13.0 -> 1.16.0
Date: Wed, 16 Sep 2026 03:29:38 +0000
Message-ID: <563759.patch.0ebed8dae6c9@nixpkgs.nixlore.dev>
In-Reply-To: <563759@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759/commits/0ebed8dae6c90e4aa8771fb88be779a44b97ea21
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzotero/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyzotero/default.nix b/pkgs/development/python-modules/pyzotero/default.nix
index c9a9dfc2d59a..fe26febd5819 100644
--- a/pkgs/development/python-modules/pyzotero/default.nix
+++ b/pkgs/development/python-modules/pyzotero/default.nix
@@ -9,7 +9,7 @@
   # dependencies
   bibtexparser,
   feedparser,
-  httpx,
+  httpx2,
   whenever,
   pytest-asyncio,
 
@@ -22,19 +22,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyzotero";
-  version = "1.13.0";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urschrei";
     repo = "pyzotero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Ew5u6+a+8wv0scyQ4IOcZWCimEQLbe9OuKBIKrPoXc=";
+    hash = "sha256-9iWBGu2VJb+lfDg2By2m2p4zC/4tOHatR5FBP86ntYs=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.14,<0.9.0" "uv-build"
+      --replace-fail "uv_build>=0.8.14,<0.12.0" "uv-build"
   '';
 
   build-system = [
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     bibtexparser
     feedparser
-    httpx
+    httpx2
     whenever
   ];
 
