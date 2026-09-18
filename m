From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegrescan: drop
Date: Fri, 18 Sep 2026 14:33:39 +0000
Message-ID: <564610.patch.dd3f30324de7@nixpkgs.nixlore.dev>
In-Reply-To: <564610@nixpkgs.nixlore.dev>
References: <564610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564610/commits/dd3f30324de78f42ac97cd5cafddf902044ec258
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream https://github.com/kud/jpegrescan archived in 2026-08-13,
author recommends using mozjpeg when possible.
---
 pkgs/by-name/jp/jpegrescan/package.nix | 55 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/jp/jpegrescan/package.nix

diff --git a/pkgs/by-name/jp/jpegrescan/package.nix b/pkgs/by-name/jp/jpegrescan/package.nix
deleted file mode 100644
index f6524d6e9afb..000000000000
--- a/pkgs/by-name/jp/jpegrescan/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  perl,
-  perlPackages,
-  libjpeg_original,
-}:
-
-stdenv.mkDerivation {
-  pname = "jpegrescan";
-  version = "unstable-2019-03-27";
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  src = fetchFromGitHub {
-    owner = "kud";
-    repo = "jpegrescan";
-    rev = "3a7de06feabeb3c3235c3decbe2557893c1abe51";
-    sha256 = "0cnl46z28lkqc5x27b8rpghvagahivrqcfvhzcsv9w1qs8qbd6dm";
-  };
-
-  patchPhase = ''
-    patchShebangs jpegrescan
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/jpegrescan
-    mv README.md $out/share/jpegrescan/
-    mkdir $out/bin
-    mv jpegrescan $out/bin
-    chmod +x $out/bin/jpegrescan
-
-    wrapProgram $out/bin/jpegrescan \
-      --prefix PATH : "${libjpeg_original}/bin:" \
-      --prefix PERL5LIB : $PERL5LIB
-  '';
-
-  propagatedBuildInputs = [ perlPackages.FileSlurp ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [ perl ];
-
-  meta = {
-    description = "Losslessly shrink any JPEG file";
-    homepage = "https://github.com/kud/jpegrescan";
-    license = lib.licenses.publicDomain;
-    maintainers = with lib.maintainers; [ ramkromberg ];
-    platforms = lib.platforms.all;
-    mainProgram = "jpegrescan";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e2eea662635f..12d53e7b336b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1233,6 +1233,7 @@ mapAliases {
   jitsi = throw "'jitsi' has been removed as it relies on gtk2 libraries"; # Added 2026-07-24
   jmtpfs = throw "'jmtpfs' has been removed, as it is unmaintained"; # Added 2026-06-06
   joplin = joplin-cli; # Added 2025-11-03
+  jpegrescan = throw "'jpegrescan' has been removed due to being archived upstream. Use mozjpeg instead."; # Added 2026-09-18
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
   jsduck = throw "jsduck has been removed, as it was broken and unmaintained upstream."; # Added 2025-12-02
   jwm-settings-manager = throw "'jwm-settings-manager' has been removed, as it is unmaintained upstream"; # Added 2026-08-01
