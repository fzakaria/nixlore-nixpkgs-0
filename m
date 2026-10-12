From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rehex: use Lua 5.5
Date: Mon, 12 Oct 2026 01:06:32 +0000
Message-ID: <573039.patch.cc977c3059c8@nixpkgs.nixlore.dev>
In-Reply-To: <573039@nixpkgs.nixlore.dev>
References: <573039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573039/commits/cc977c3059c82e7c83f3ddd0010bba4961fbe4c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

REHex 0.64.0 supports Lua 5.5. Keep the interpreter and Busted from
its matching package set.

Ref #570322
---
 pkgs/by-name/re/rehex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rehex/package.nix b/pkgs/by-name/re/rehex/package.nix
index caea76205036..7005636bf280 100644
--- a/pkgs/by-name/re/rehex/package.nix
+++ b/pkgs/by-name/re/rehex/package.nix
@@ -11,7 +11,7 @@
   jansson,
   libunistring,
   wxwidgets_3_2,
-  lua53Packages,
+  lua55Packages,
   perlPackages,
   gtk3,
   nix-update-script,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libunistring
     wxwidgets_3_2
   ]
-  ++ (with lua53Packages; [
+  ++ (with lua55Packages; [
     lua
     busted
   ])
