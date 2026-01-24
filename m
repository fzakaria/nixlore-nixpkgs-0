From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] newcomputermodern: use mkFont
Date: Sat, 24 Jan 2026 23:09:28 +0000
Message-ID: <483493.patch.e2328cbe2450@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493/commits/e2328cbe24508cd00addee9095d0a887b7114b59
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newcomputermodern/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ne/newcomputermodern/package.nix b/pkgs/by-name/ne/newcomputermodern/package.nix
index b7aaa298159e..d334ec9ff0db 100644
--- a/pkgs/by-name/ne/newcomputermodern/package.nix
+++ b/pkgs/by-name/ne/newcomputermodern/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  stdenvNoCC,
+  mkFont,
   fetchgit,
   fontforge,
   gitUpdater,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+mkFont (finalAttrs: {
   pname = "newcomputermodern";
   version = "7.1.1";
 
@@ -31,12 +31,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-    install -m444 -Dt $out/share/fonts/opentype/public sfd/*.otf
-    runHook postInstall
-  '';
-
   passthru.updateScript = gitUpdater { };
 
   meta = {
