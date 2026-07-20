From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_shira:_1.8.2_=E2=86=92_1.8.5?=
Date: Mon, 20 Jul 2026 08:37:33 +0000
Message-ID: <543764.patch.20eb653eb0dd@nixpkgs.nixlore.dev>
In-Reply-To: <543764@nixpkgs.nixlore.dev>
References: <543764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543764/commits/20eb653eb0dde2f3a9558f7379ae3bc2e7772190
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shira/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix
index 9d43604560f7..418b9d1f3c85 100644
--- a/pkgs/by-name/sh/shira/package.nix
+++ b/pkgs/by-name/sh/shira/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "shira";
-  version = "1.8.2";
+  version = "1.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KraXen72";
     repo = "shira";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SgxEvIpjRfc0saoarqw8KySwhbk1UYCGjMcbhhWMhZg=";
+    hash = "sha256-SPR2Jtc6mYURwMl4c/v2fPGydBu7aOhrvetgFoBvjoM=";
   };
 
   build-system = [
@@ -31,6 +31,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ytmusicapi
   ];
 
+  # Needed because of:
+  # yt-dlp==2026.3.17 not satisfied by version 2026.7.4
+  pythonRelaxDeps = [
+    "yt-dlp"
+  ];
+
   makeWrapperArgs = [
     "--prefix PATH : ${
       lib.makeBinPath [
