From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccal: drop
Date: Sun, 25 Oct 2026 19:23:51 +0000
Message-ID: <578950.patch.62afb12430f1@nixpkgs.nixlore.dev>
In-Reply-To: <578950@nixpkgs.nixlore.dev>
References: <578950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578950/commits/62afb12430f16be7813b0d731a582a9a51231e33
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccal/package.nix | 42 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/cc/ccal/package.nix

diff --git a/pkgs/by-name/cc/ccal/package.nix b/pkgs/by-name/cc/ccal/package.nix
deleted file mode 100644
index 547270481821..000000000000
--- a/pkgs/by-name/cc/ccal/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  ghostscript_headless, # for ps2pdf binary
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ccal";
-  version = "2.5.3";
-  src = fetchurl {
-    url = "https://ccal.chinesebay.com/ccal-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-PUy9yfkFzgKrSEBB+79/C3oxmuajUMbBbWNuGlpQ35Y=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  makeFlags = [
-    "CXX:=$(CXX)"
-    "BINDIR=$(out)/bin"
-    "MANDIR=$(out)/share/man"
-  ];
-  installTargets = [
-    "install"
-    "install-man"
-  ];
-
-  # ccalpdf depends on a `ps2pdf` binary in PATH
-  postFixup = ''
-    wrapProgram $out/bin/ccalpdf \
-      --prefix PATH : ${lib.makeBinPath [ ghostscript_headless ]}:$out/bin
-  '';
-
-  meta = {
-    homepage = "https://ccal.chinesebay.com/ccal.htm";
-    description = "Command line Chinese calendar viewer, similar to cal";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ sharzy ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a6a123c7cc7..27e0155be531 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -497,6 +497,7 @@ mapAliases {
   catnip-gtk4 = throw "'catnip-gtk4' has been removed, as it has been unmaintained upstream since June 2023, use cavasik instead"; # Added 2026-01-01
   cavalier = throw "'cavalier' has been removed due to lack of maintenance upstream. Consider using cavasik instead"; # Added 2026-09-26
   cb2bib = throw "'cb2bib' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
+  ccal = throw "'ccal' has been removed because its upstream source is no longer available"; # Added 2026-10-26
   cdktf-cli = warnAlias "'cdktf-cli' has been renamed to/replaced by 'cdktn-cli'" cdktn-cli; # Added 2026-02-18
   cdparanoiaIII = cdparanoia-iii; # Added 2026-02-08
   cdwe = throw "'cdwe' has been removed, as it has been unmaintained upstream since June 2023"; # Added 2026-01-01
