From: "Polina Vishneva" <poli@0iq.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linearmouse: fix broken code signature
Date: Wed, 09 Dec 2026 15:27:02 +0000
Message-ID: <599877.patch.491b45fdbd15@nixpkgs.nixlore.dev>
In-Reply-To: <599877@nixpkgs.nixlore.dev>
References: <599877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599877/commits/491b45fdbd158d12706c9036692255f3375de7f6
X-GitHub-Login: poli0iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7zz extracts xattrs as regular "file:xattr" files, which breaks the
bundle's signature.
---
 pkgs/by-name/li/linearmouse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
index 6def39908c86..c262c5855d9a 100644
--- a/pkgs/by-name/li/linearmouse/package.nix
+++ b/pkgs/by-name/li/linearmouse/package.nix
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   # linearmouse is apfs for some reason and undmg doesnt support that lol
   nativeBuildInputs = [ _7zz ];
-  unpackCmd = "7zz x $curSrc";
+  unpackCmd = "7zz x '-xr!*:com.apple.*' $curSrc";
   sourceRoot = "LinearMouse.app";
 
   dontPatch = true;
