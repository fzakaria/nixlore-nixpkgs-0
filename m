From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgformatter: add update script
Date: Wed, 04 Feb 2026 10:43:32 +0000
Message-ID: <486885.patch.bbb3e5cfd540@nixpkgs.nixlore.dev>
In-Reply-To: <486885@nixpkgs.nixlore.dev>
References: <486885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486885/commits/bbb3e5cfd5408c39d645b10ff8d0a7ca702eb039
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgformatter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index dec1d0fb38c4..e8f2e449bcfe 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -3,6 +3,7 @@
   perlPackages,
   fetchFromGitHub,
   versionCheckHook,
+  nix-update-script,
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -43,6 +44,8 @@ perlPackages.buildPerlPackage rec {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "PostgreSQL SQL syntax beautifier that can work as a console program or as a CGI";
     homepage = "https://github.com/darold/pgFormatter";
