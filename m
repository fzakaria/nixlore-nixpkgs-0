From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] semodule-utils: 3.8.1 -> 3.10
Date: Sun, 01 Feb 2026 03:03:37 +0000
Message-ID: <485821.patch.f1de0b56f4fe@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/f1de0b56f4feb1a25dd97b817a63e26f8e2e47e5
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semodule-utils/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/semodule-utils/package.nix b/pkgs/by-name/se/semodule-utils/package.nix
index 7b07203947ab..c4a98cd173d6 100644
--- a/pkgs/by-name/se/semodule-utils/package.nix
+++ b/pkgs/by-name/se/semodule-utils/package.nix
@@ -5,15 +5,15 @@
   libsepol,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "semodule-utils";
-  version = "3.8.1";
+  version = "3.10";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${se_url}/${version}/semodule-utils-${version}.tar.gz";
-    sha256 = "sha256-dwWw2wWcU6IdanfAtQ9sRn2RoOqS/4dfHJNSfNJ2I5U=";
+    url = "${finalAttrs.se_url}/${finalAttrs.version}/semodule-utils-${finalAttrs.version}.tar.gz";
+    hash = "sha256-HC8UzAmMu011kS0THF90fnAkbhBC5y8qtA4o9Tz0XBA=";
   };
 
   buildInputs = [ libsepol ];
@@ -29,4 +29,4 @@ stdenv.mkDerivation rec {
     inherit (libsepol.meta) homepage platforms;
     maintainers = with lib.maintainers; [ RossComputerGuy ];
   };
-}
+})
