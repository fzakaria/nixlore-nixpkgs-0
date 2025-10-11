From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himitsu-firefox: drop
Date: Sat, 11 Oct 2025 04:07:45 +0000
Message-ID: <450892.patch.23b97dae4694@nixpkgs.nixlore.dev>
In-Reply-To: <450892@nixpkgs.nixlore.dev>
References: <450892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450892/commits/23b97dae469423c2b875ac90af0f5ba91b0abad3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/hi/himitsu-firefox/package.nix | 55 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/hi/himitsu-firefox/package.nix

diff --git a/pkgs/by-name/hi/himitsu-firefox/package.nix b/pkgs/by-name/hi/himitsu-firefox/package.nix
deleted file mode 100644
index 8c680f269dd3..000000000000
--- a/pkgs/by-name/hi/himitsu-firefox/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromSourcehut,
-  hare,
-  himitsu,
-  zip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "himitsu-firefox";
-  version = "0.3";
-
-  src = fetchFromSourcehut {
-    name = pname + "-src";
-    owner = "~sircmpwn";
-    repo = "himitsu-firefox";
-    rev = "d6d0fdb30aefc93f6ff7d48e5737557051f1ffea";
-    hash = "sha256-5RbNdEGPnfDt1KDeU2LnuRsqqqMRyV/Dh2cgEWkz4vQ=";
-  };
-
-  nativeBuildInputs = [
-    hare
-    zip
-  ];
-
-  buildInputs = [
-    himitsu
-  ];
-
-  preConfigure = ''
-    export HARECACHE=$(mktemp -d)
-  '';
-
-  buildFlags = [ "LIBEXECDIR=$(out)/libexec" ];
-
-  # Only install the native component; per the docs:
-  # > To install the add-on for Firefox ESR, run make install-xpi. Be advised
-  # > that this will probably not work. The recommended installation procedure
-  # > for the native extension is to install it from addons.mozilla.org instead.
-  installTargets = [ "install-native" ];
-  installFlags = [
-    "PREFIX="
-    "DESTDIR=$(out)"
-  ];
-
-  meta = with lib; {
-    homepage = "https://git.sr.ht/~sircmpwn/himitsu-firefox";
-    description = "Himitsu integration for Firefox";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ auchter ];
-    inherit (hare.meta) platforms badPlatforms;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8880d26a6e64..a9bd3c678775 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1191,6 +1191,7 @@ mapAliases {
   hiawatha = throw "hiawatha has been removed, since it is no longer actively supported upstream, nor well maintained in nixpkgs"; # Added 2025-09-10
   hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # added 2025-08-20
+  himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hll2390dw-cups = throw "The hll2390dw-cups package was dropped since it was unmaintained."; # Added 2024-06-21
   hoarder = throw "'hoarder' has been renamed to 'karakeep'"; # Added 2025-04-21
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
