From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metadata-cleaner: use python312
Date: Mon, 01 Sep 2025 20:42:44 +0000
Message-ID: <439319.patch.d4a3cef73497@nixpkgs.nixlore.dev>
In-Reply-To: <439319@nixpkgs.nixlore.dev>
References: <439319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439319/commits/d4a3cef73497ebad7985cf39a7d93aa953c1b016
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metadata-cleaner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metadata-cleaner/package.nix b/pkgs/by-name/me/metadata-cleaner/package.nix
index 686ec13faded..b50f7134dbe1 100644
--- a/pkgs/by-name/me/metadata-cleaner/package.nix
+++ b/pkgs/by-name/me/metadata-cleaner/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python312Packages,
   fetchFromGitLab,
   appstream,
   desktop-file-utils,
@@ -18,7 +18,7 @@
   wrapGAppsHook4,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python312Packages.buildPythonApplication rec {
   pname = "metadata-cleaner";
   version = "2.5.6";
   pyproject = false;
@@ -51,7 +51,7 @@ python3.pkgs.buildPythonApplication rec {
     poppler_gi
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python312Packages; [
     mat2
     pygobject3
   ];
