From: =?utf-8?q?Markus_J=C3=B6rg?= <markus-joerg@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zettlr: add updateScript
Date: Tue, 20 Jan 2026 22:36:01 +0000
Message-ID: <482097.patch.675cf00b26e7@nixpkgs.nixlore.dev>
In-Reply-To: <482097@nixpkgs.nixlore.dev>
References: <482097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482097/commits/675cf00b26e7b7de8e23f00bf6f5abb2fbc3631d
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zettlr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index 403e9b637599..a8306bc3f4ed 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   makeWrapper,
+  nix-update-script,
 }:
 
 # Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
@@ -37,6 +38,8 @@ appimageTools.wrapType2 rec {
       --replace-fail 'Exec=AppRun' 'Exec=${pname}'
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Markdown editor for writing academic texts and taking notes";
     homepage = "https://www.zettlr.com";
