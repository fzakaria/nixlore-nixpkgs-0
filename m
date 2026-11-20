From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch{,-unwrapped}: fix darwin build with glib
Date: Fri, 20 Nov 2026 20:33:47 +0000
Message-ID: <590986.patch.2c018325ce43@nixpkgs.nixlore.dev>
In-Reply-To: <590986@nixpkgs.nixlore.dev>
References: <590986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590986/commits/2c018325ce435b7b8049f4fbd9d24f4d7d6cd926
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package 'glib-2.0', required by 'chafa', not found
> Package glib-2.0 was not found in the pkg-config search path.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fa/fastfetch-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
index 7684f6e20834..bc42c50db84a 100644
--- a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
+++ b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     chafa
+    glib
     imagemagick
     sqlite
     yyjson
@@ -85,7 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     dconf
     ddcutil
     enlightenment.efl
-    glib
     libdrm
     libelf
     libglvnd
