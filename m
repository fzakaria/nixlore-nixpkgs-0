From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] joomscan: unstable-2021-06-08 -> 0.0.7-unstable-2023-11-30
Date: Tue, 18 Nov 2025 20:29:05 +0000
Message-ID: <462998.patch.4487664019be@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998/commits/4487664019be914c498cc68063e96084a7001694
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/owasp/joomscan/compare/79315393509caa39895e553c489667636ac31b85...2ea8cc7792b3893b80a52e4ad7cc32a1a9dbf7fc
---
 pkgs/by-name/jo/joomscan/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joomscan/package.nix b/pkgs/by-name/jo/joomscan/package.nix
index 8f145f05a443..a5498dd55701 100644
--- a/pkgs/by-name/jo/joomscan/package.nix
+++ b/pkgs/by-name/jo/joomscan/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   perl,
   makeWrapper,
+  nix-update-script,
 }:
 
 let
@@ -16,13 +17,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "joomscan";
-  version = "unstable-2021-06-08";
+  version = "0.0.7-unstable-2023-11-30";
 
   src = fetchFromGitHub {
     owner = "owasp";
     repo = "joomscan";
-    rev = "79315393509caa39895e553c489667636ac31b85";
-    sha256 = "Yg91iUhqbKZyPghiX0UZ7S1ql0DZLtPHOk9VEY1ZZOg=";
+    rev = "2ea8cc7792b3893b80a52e4ad7cc32a1a9dbf7fc";
+    sha256 = "sha256-Rmcp6Z2Na5Ro2C6GP8RWCpXDwEu75sJDMfcQyFDGPLQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -38,6 +39,10 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Joomla Vulnerability Scanner";
     homepage = "https://wiki.owasp.org/index.php/Category:OWASP_Joomla_Vulnerability_Scanner_Project";
