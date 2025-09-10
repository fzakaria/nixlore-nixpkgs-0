From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticpp: drop
Date: Wed, 10 Sep 2025 03:57:43 +0000
Message-ID: <441664.patch.3bada5a1988b@nixpkgs.nixlore.dev>
In-Reply-To: <441664@nixpkgs.nixlore.dev>
References: <441664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441664/commits/3bada5a1988bd60bb6897ce8c439bc6acc56b51c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream has already been archived.
---
 pkgs/by-name/ti/ticpp/package.nix | 37 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/ti/ticpp/package.nix

diff --git a/pkgs/by-name/ti/ticpp/package.nix b/pkgs/by-name/ti/ticpp/package.nix
deleted file mode 100644
index 5bbc2c31a50b..000000000000
--- a/pkgs/by-name/ti/ticpp/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation {
-  pname = "ticpp";
-  version = "0-unstable-2019-01-09";
-
-  src = fetchFromGitHub {
-    owner = "wxFormBuilder";
-    repo = "ticpp";
-    rev = "eb79120ea16b847ce9f483a298a394050f463d6b";
-    sha256 = "0xk4cy0xbkr6326cqd1vd6b2x0rfsx4iz2sq8f5jz3yl3slxgjm2";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [ "-DBUILD_TICPP_DLL=1" ];
-
-  installPhase = ''
-    cd ..
-    mkdir -p $out/lib
-    install build/*.{a,so} $out/lib
-    mkdir -p $out/include
-    install *.h $out/include
-  '';
-
-  meta = {
-    description = "Interface to TinyXML";
-    license = lib.licenses.mit;
-    homepage = "https://github.com/wxFormBuilder/ticpp";
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 847f9e18bef3..11bd0c36e56d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2358,6 +2358,7 @@ mapAliases {
   thiefmd = throw "'thiefmd' has been removed due to lack of maintenance upstream and incompatible with newer Pandoc. Please use 'apostrophe' or 'folio' instead"; # Added 2025-02-20
   thefuck = throw "'thefuck' has been removed due to lack of maintenance upstream and incompatible with python 3.12+. Consider using 'pay-respects' instead"; # Added 2025-05-30
   invalidateFetcherByDrvHash = testers.invalidateFetcherByDrvHash; # Added 2022-05-05
+  ticpp = throw "'ticpp' has been removed due to being unmaintained"; # Added 2025-09-10
   tijolo = throw "'tijolo' has been removed due to being unmaintained"; # Added 2024-12-27
   timescale-prometheus = throw "'timescale-prometheus' has been renamed to/replaced by 'promscale'"; # Converted to throw 2024-10-17
   tightvnc = throw "'tightvnc' has been removed as the version 1.3 is not maintained upstream anymore and is insecure"; # Added 2024-08-22
