From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpage: drop
Date: Tue, 05 May 2026 15:23:09 +0000
Message-ID: <516909.patch.a3560b4a6f0b@nixpkgs.nixlore.dev>
In-Reply-To: <516909@nixpkgs.nixlore.dev>
References: <516909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516909/commits/a3560b4a6f0b2f16e929483963ca17e3a9385bba
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpage/package.nix | 37 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/mp/mpage/package.nix

diff --git a/pkgs/by-name/mp/mpage/package.nix b/pkgs/by-name/mp/mpage/package.nix
deleted file mode 100644
index f9eca32cb763..000000000000
--- a/pkgs/by-name/mp/mpage/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mpage";
-  version = "2.5.8";
-
-  src = fetchurl {
-    url = "https://www.mesa.nl/pub/mpage/mpage-${finalAttrs.version}.tgz";
-    sha256 = "sha256-I1HpHSV5SzWN9mGPF6cBOijTUOwgQI/gb4Ej3EZz/pM=";
-  };
-
-  postPatch = ''
-    sed -i "Makefile" -e "s|^ *PREFIX *=.*$|PREFIX = $out|g"
-    substituteInPlace Makefile --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
-  '';
-
-  meta = {
-    description = "Many-to-one page printing utility";
-    mainProgram = "mpage";
-
-    longDescription = ''
-      Mpage reads plain text files or PostScript documents and prints
-      them on a PostScript printer with the text reduced in size so
-      that several pages appear on one sheet of paper.  This is useful
-      for viewing large printouts on a small amount of paper.  It uses
-      ISO 8859.1 to print 8-bit characters.
-    '';
-
-    license = lib.licenses.gpl2Plus;
-    homepage = "http://www.mesa.nl/pub/mpage/";
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d04309901da9..f2e82724026e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1420,6 +1420,7 @@ mapAliases {
   morty = throw "morty has been removed, as searxng removed support for it and it was unmaintained."; # Added 2025-09-26
   moz-phab = throw "'moz-phab' has been renamed to/replaced by 'mozphab'"; # Converted to throw 2025-10-27
   mp3splt = throw "'mp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
+  mpage = throw "'mpage' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   mpc-cli = throw "'mpc-cli' has been renamed to/replaced by 'mpc'"; # Converted to throw 2025-10-27
   mpc_cli = throw "'mpc_cli' has been renamed to/replaced by 'mpc'"; # Converted to throw 2025-10-27
   mpdevil = throw "'mpdevil' has been renamed to/replaced by 'plattenalbum'"; # Converted to throw 2025-10-27
