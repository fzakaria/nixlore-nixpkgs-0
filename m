From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnu-efi: use --replace-fail
Date: Wed, 09 Dec 2026 22:14:19 +0000
Message-ID: <600052.patch.dd2f8da6f5dc@nixpkgs.nixlore.dev>
In-Reply-To: <600052@nixpkgs.nixlore.dev>
References: <600052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600052/commits/dd2f8da6f5dcfc12ce43274daa072de92c95c899
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 35cb346db6ae..9cb7beebbc44 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Make.defaults \
-      --replace "-Werror" ""
+      --replace-fail "-Werror" ""
   '';
 
   passthru.tests = {
