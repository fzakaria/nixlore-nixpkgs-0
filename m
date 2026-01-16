From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgformatter: add version check
Date: Fri, 16 Jan 2026 15:13:09 +0000
Message-ID: <480724.patch.2be52a01e49f@nixpkgs.nixlore.dev>
In-Reply-To: <480724@nixpkgs.nixlore.dev>
References: <480724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480724/commits/2be52a01e49f8664802c3b96b42bf6c2fe4a56f3
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgformatter/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index 06688871fb5a..dec1d0fb38c4 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -2,6 +2,7 @@
   lib,
   perlPackages,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -38,6 +39,10 @@ perlPackages.buildPerlPackage rec {
     patchShebangs .
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "PostgreSQL SQL syntax beautifier that can work as a console program or as a CGI";
     homepage = "https://github.com/darold/pgFormatter";
