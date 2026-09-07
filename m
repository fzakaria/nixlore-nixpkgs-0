From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typescript_7: remove $out/bin/tsgo
Date: Mon, 07 Sep 2026 15:22:13 +0000
Message-ID: <560917.patch.0ff529a1df64@nixpkgs.nixlore.dev>
In-Reply-To: <560917@nixpkgs.nixlore.dev>
References: <560917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560917/commits/0ff529a1df644c578db31c089ff314dc09083f01
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tsgo symlink was kept for backward compatibility when the package was
named typescript-go.
Since it was renamed to typescript_7, we can remove this symlink.

Follow-up:
* 37cee940fb6189f93930800d9cddfe0ef75c72f8
* fb0d03977c62a27dd4259ff55e7ab66045094c43
---
 pkgs/by-name/ty/typescript_7/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ty/typescript_7/package.nix b/pkgs/by-name/ty/typescript_7/package.nix
index 40e88778c44d..00bdbc982e6d 100644
--- a/pkgs/by-name/ty/typescript_7/package.nix
+++ b/pkgs/by-name/ty/typescript_7/package.nix
@@ -58,7 +58,6 @@ buildGoModule (finalAttrs: {
     mv "$out/bin/tsgo" "$lib_dir/tsc"
 
     ln -s "$lib_dir/tsc" "$out/bin/tsc"
-    ln -s "$lib_dir/tsc" "$out/bin/tsgo"
   '';
 
   nativeInstallCheckInputs = [
