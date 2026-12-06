From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntbtls: drop
Date: Sun, 06 Dec 2026 17:16:17 +0000
Message-ID: <598374.patch.3bdb72a2ba8f@nixpkgs.nixlore.dev>
In-Reply-To: <598374@nixpkgs.nixlore.dev>
References: <598374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598374/commits/3bdb72a2ba8fd1471e8f7ee3f171e39b00b77dc6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntbtls is an old and seemingly not-well-maintained cryptography library
from the gnupg folks. it only supports tls 1.2, which means that modern
applications should absolutely not be *adding* dependencies on this. it
is also just incredibly niche and doesn't seem super wise to use. back
in february 2025, the homepage had very loud disclaimers which said

> WARNING: Although this library is based on code from PolarSSL (now
> known as mbedTLS) it is pretty young and NOT WELL TESTED.

and given it hasn't seen non-build-system commits since 2022, we have
our doubts that that's changed.
---
 pkgs/by-name/nt/ntbtls/package.nix | 46 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/nt/ntbtls/package.nix

diff --git a/pkgs/by-name/nt/ntbtls/package.nix b/pkgs/by-name/nt/ntbtls/package.nix
deleted file mode 100644
index f9aee72fe168..000000000000
--- a/pkgs/by-name/nt/ntbtls/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  libgpg-error,
-  libgcrypt,
-  libksba,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ntbtls";
-  version = "0.3.2";
-
-  src = fetchurl {
-    url = "mirror://gnupg/ntbtls/ntbtls-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-vfy5kCSs7JxsS5mK1juzkh30z+5KdyrWwMoyTbvysHw=";
-  };
-
-  outputs = [
-    "dev"
-    "out"
-  ];
-
-  buildInputs = [
-    libgcrypt
-    libgpg-error
-    libksba
-    zlib
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
-
-  postInstall = ''
-    moveToOutput "bin/ntbtls-config" $dev
-  '';
-
-  meta = {
-    description = "Tiny TLS 1.2 only implementation";
-    mainProgram = "ntbtls-config";
-    homepage = "https://www.gnupg.org/software/ntbtls/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 680e07af7aad..262573c543da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2067,6 +2067,7 @@ mapAliases {
   noto-fonts-extra = throw "'noto-fonts-extra' has been renamed to/replaced by 'noto-fonts'"; # Converted to throw 2025-10-27
   nrpl = throw "'nrpl' has been removed as it depends on pcre, which is deprecated"; # Added 2026-06-25
   NSPlist = throw "'NSPlist' has been renamed to/replaced by 'nsplist'"; # Converted to throw 2025-10-27
+  ntbtls = throw "'ntbtls' has been removed as it is poorly maintained, unused in Nixpkgs, and only supports TLS 1.2"; # Added 2026-12-06
   nufraw = throw "'nufraw' has been removed as the UI depended on the deprecated GTK2 engine."; # Added 2026-08-03
   nufraw-thumbnailer = throw "'nufraw-thumbnailer' has been removed as the UI depended on the deprecated GTK2 engine."; # Added 2026-08-03
   nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
