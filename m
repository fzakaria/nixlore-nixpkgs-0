From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xhyve: drop
Date: Sat, 10 Oct 2026 00:09:38 +0000
Message-ID: <572291.patch.ad4ea73728dc@nixpkgs.nixlore.dev>
In-Reply-To: <572291@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291/commits/ad4ea73728dccf8adcb13dd67eb341b9dd8c4fe0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only supported x86_64-darwin, which is no longer supported in 26.11.
---
 pkgs/by-name/xh/xhyve/package.nix | 48 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/xh/xhyve/package.nix

diff --git a/pkgs/by-name/xh/xhyve/package.nix b/pkgs/by-name/xh/xhyve/package.nix
deleted file mode 100644
index e7e9bb506de2..000000000000
--- a/pkgs/by-name/xh/xhyve/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xhyve";
-  version = "20210203";
-
-  src = fetchFromGitHub {
-    owner = "machyve";
-    repo = "xhyve";
-    rev = "83516a009c692ea5d2993d1071e68d05d359b11e";
-    sha256 = "1pjdg4ppy6qh3vr1ls5zyw3jzcvwny9wydnmfpadwij1hvns7lj3";
-  };
-
-  buildInputs = [
-    zlib
-  ];
-
-  # Don't use git to determine version
-  prePatch = ''
-    substituteInPlace Makefile \
-      --replace 'shell git describe --abbrev=6 --dirty --always --tags' "$version"
-  '';
-
-  makeFlags = [
-    "CFLAGS+=-Wno-shift-sign-overflow"
-    ''CFLAGS+=-DVERSION=\"${version}\"''
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp build/xhyve $out/bin
-  '';
-
-  meta = {
-    description = "Lightweight Virtualization on macOS Based on bhyve";
-    homepage = "https://github.com/mist64/xhyve";
-    maintainers = [ ];
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.darwin;
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e93aea5303c0..ab8e993666ce 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2972,6 +2972,7 @@ mapAliases {
   xflux = throw "'xflux' has been removed as it was unmaintained"; # Added 2025-08-22
   xflux-gui = throw "'xflux-gui' has been removed as it was unmaintained"; # Added 2025-08-22
   xhtml1 = throw "'xhtml1' has been removed because it was superseded in 2018"; # Added 2026-07-24
+  xhyve = throw "'xhyve' has been removed because x86_64-darwin is no longer supported"; # Added 2026-10-26
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
   xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
   xkeyboardconfig = xkeyboard-config; # Added 2026-02-04
