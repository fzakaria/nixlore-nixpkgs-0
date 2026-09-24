From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djvu2pdf: drop
Date: Thu, 24 Sep 2026 17:24:58 +0000
Message-ID: <566584.patch.b710828986fb@nixpkgs.nixlore.dev>
In-Reply-To: <566584@nixpkgs.nixlore.dev>
References: <566584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566584/commits/b710828986fb80cf696bfeeae7b221668b46b4a7
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djvu2pdf/package.nix | 44 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/dj/djvu2pdf/package.nix

diff --git a/pkgs/by-name/dj/djvu2pdf/package.nix b/pkgs/by-name/dj/djvu2pdf/package.nix
deleted file mode 100644
index 9d15d9a77fb7..000000000000
--- a/pkgs/by-name/dj/djvu2pdf/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  fetchurl,
-  djvulibre,
-  ghostscript,
-  which,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "0.9.2";
-  pname = "djvu2pdf";
-
-  src = fetchurl {
-    url = "https://0x2a.at/site/projects/djvu2pdf/djvu2pdf-${finalAttrs.version}.tar.gz";
-    sha256 = "0v2ax30m7j1yi4m02nzn9rc4sn4vzqh5vywdh96r64j4pwvn5s5g";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -p djvu2pdf $out/bin
-    wrapProgram $out/bin/djvu2pdf --prefix PATH : ${
-      lib.makeBinPath [
-        ghostscript
-        djvulibre
-        which
-      ]
-    }
-
-    mkdir -p $out/man/man1
-    cp -p djvu2pdf.1.gz $out/man/man1
-  '';
-
-  meta = {
-    description = "Convert DjVu files to PDF files";
-    homepage = "https://0x2a.at/site/projects/djvu2pdf/";
-    license = lib.licenses.gpl1Only;
-    platforms = lib.platforms.all;
-    mainProgram = "djvu2pdf";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a3122d2a50de..44575272597b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -698,6 +698,7 @@ mapAliases {
   disk-inventory-x = throw "disk-inventory-x has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   DisnixWebService = warnAlias "'DisnixWebService' has been renamed to 'disnix-web-service'" disnix-web-service; # Added 2026-01-14
   djmount = throw "'djmount' has been removed as it is no longer maintained"; # Added 2026-05-19
+  djvu2pdf = throw "'djvu2pdf' has been removed as it was unmaintained"; # Added 2026-09-20
   dleyna-connector-dbus = throw "'dleyna-connector-dbus' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-core = throw "'dleyna-core' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
