From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] ipamjfont: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:33 +0000
Message-ID: <498095.patch.7c362476f812@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/7c362476f8129f3ae41cb6d8189fbe7108474cab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipamjfont/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipamjfont/package.nix b/pkgs/by-name/ip/ipamjfont/package.nix
index ac74a663fef3..a6e200d8b974 100644
--- a/pkgs/by-name/ip/ipamjfont/package.nix
+++ b/pkgs/by-name/ip/ipamjfont/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = lib.getExe (writeShellApplication {
-      name = "${finalAttrs.pname}-updater";
+      name = "ipamjfont-updater";
 
       runtimeInputs = [
         curl
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             grep --perl-regexp --only-matching 'meta.+?ipamjm\K[0-9]+'
         )"
         version="''${suffix:0:3}.''${suffix:3:2}"
-        update-source-version '${finalAttrs.pname}' "$version" --ignore-same-version --print-changes
+        update-source-version 'ipamjfont' "$version" --ignore-same-version --print-changes
       '';
     });
   };
