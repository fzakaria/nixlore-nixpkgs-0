From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pingvin-share: drop
Date: Sat, 08 Nov 2025 11:04:15 +0000
Message-ID: <459713.patch.0c6dc88d490f@nixpkgs.nixlore.dev>
In-Reply-To: <459713@nixpkgs.nixlore.dev>
References: <459713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459713/commits/0c6dc88d490f8ee6c9f66c0199763252e4d22fde
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pingvin-share.backend` package is broken [1] and upstream was
archived in June 2025 [2].

[1] https://hydra.nixos.org/build/311660333/nixlog/1
[2] https://github.com/stonith404/pingvin-share
---
 .../web-apps/pingvin-share/backend.nix        | 50 -------------------
 .../web-apps/pingvin-share/default.nix        | 21 --------
 .../web-apps/pingvin-share/frontend.nix       | 42 ----------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 1 insertion(+), 115 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/pingvin-share/backend.nix
 delete mode 100644 pkgs/servers/web-apps/pingvin-share/default.nix
 delete mode 100644 pkgs/servers/web-apps/pingvin-share/frontend.nix

diff --git a/pkgs/servers/web-apps/pingvin-share/backend.nix b/pkgs/servers/web-apps/pingvin-share/backend.nix
deleted file mode 100644
index fc9ea5c55c17..000000000000
--- a/pkgs/servers/web-apps/pingvin-share/backend.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  vips,
-  pkg-config,
-  prisma,
-  src,
-  version,
-  nixosTests,
-}:
-
-buildNpmPackage {
-  pname = "pingvin-share-backend";
-  inherit version;
-
-  src = "${src}/backend";
-
-  npmInstallFlags = [ "--build-from-source" ];
-  installPhase = ''
-    cp -r . $out
-    ln -s $out/node_modules/.bin $out/bin
-  '';
-
-  preBuild = ''
-    prisma generate
-  '';
-
-  buildInputs = [ vips ];
-  nativeBuildInputs = [
-    pkg-config
-    prisma
-  ];
-
-  npmDepsHash = "sha256-bc2suSGa7YTonIhUxEtNzdIUeUBubwJ6upW2tydVCnU=";
-  makeCacheWritable = true;
-  npmFlags = [ "--legacy-peer-deps" ];
-
-  passthru.tests = {
-    pingvin-share = nixosTests.pingvin-share;
-  };
-
-  meta = {
-    description = "Backend of pingvin-share, a self-hosted file sharing platform";
-    homepage = "https://github.com/stonith404/pingvin-share";
-    downloadPage = "https://github.com/stonith404/pingvin-share/releases";
-    changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ ratcornu ];
-  };
-}
diff --git a/pkgs/servers/web-apps/pingvin-share/default.nix b/pkgs/servers/web-apps/pingvin-share/default.nix
deleted file mode 100644
index 6a607d957902..000000000000
--- a/pkgs/servers/web-apps/pingvin-share/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  callPackage,
-  fetchFromGitHub,
-}:
-
-let
-  version = "1.13.0";
-  src = fetchFromGitHub {
-    owner = "stonith404";
-    repo = "pingvin-share";
-    rev = "v${version}";
-    hash = "sha256-FWc0Yo2Phh8ee5izHj0ol1pwLSVJgIqyeaJo1o4drsM=";
-  };
-in
-
-lib.recurseIntoAttrs {
-  backend = callPackage ./backend.nix { inherit src version; };
-
-  frontend = callPackage ./frontend.nix { inherit src version; };
-}
diff --git a/pkgs/servers/web-apps/pingvin-share/frontend.nix b/pkgs/servers/web-apps/pingvin-share/frontend.nix
deleted file mode 100644
index 15a2e7764de9..000000000000
--- a/pkgs/servers/web-apps/pingvin-share/frontend.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  vips,
-  pkg-config,
-  src,
-  version,
-  nixosTests,
-}:
-
-buildNpmPackage {
-  pname = "pingvin-share-frontend";
-  inherit version;
-
-  src = "${src}/frontend";
-
-  npmInstallFlags = [ "--build-from-source" ];
-  installPhase = ''
-    cp -r . $out
-    ln -s $out/node_modules/.bin $out/bin
-  '';
-
-  buildInputs = [ vips ];
-  nativeBuildInputs = [ pkg-config ];
-
-  npmDepsHash = "sha256-ykq98Bd67TY/t8JYraii7XnCIoSLk454decdHpQGorw=";
-  makeCacheWritable = true;
-  npmFlags = [ "--legacy-peer-deps" ];
-
-  passthru.tests = {
-    pingvin-share = nixosTests.pingvin-share;
-  };
-
-  meta = {
-    description = "Frontend of pingvin-share, a self-hosted file sharing platform";
-    homepage = "https://github.com/stonith404/pingvin-share";
-    downloadPage = "https://github.com/stonith404/pingvin-share/releases";
-    changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ ratcornu ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 55ae9d9c4cbc..05695f66d677 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1288,6 +1288,7 @@ mapAliases {
   pidgin-xmpp-receipts = throw "'pidgin-xmpp-receipts' has been renamed to/replaced by 'pidginPackages.pidgin-xmpp-receipts'"; # Converted to throw 2025-10-27
   pilipalax = throw "'pilipalax' has been removed from nixpkgs due to it not being maintained"; # Added 2025-07-25
   pinentry = throw "'pinentry' has been removed. Pick an appropriate variant like 'pinentry-curses' or 'pinentry-gnome3'"; # Converted to throw 2025-10-26
+  pingvin-share = throw "'pingvin-share' has been removed as it was broken and archived upstream"; # Added 2025-11-08
   piper-train = throw "piper-train is now part of the piper package using the `withTrain` override"; # Added 2025-09-03
   plasma-applet-volumewin7mixer = throw "'plasma-applet-volumewin7mixer' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   plasma-pass = throw "'plasma-pass' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e1e26fedd55..1566cd682797 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8129,8 +8129,6 @@ with pkgs;
     physfs
     ;
 
-  pingvin-share = callPackage ../servers/web-apps/pingvin-share { };
-
   pipelight = callPackage ../tools/misc/pipelight {
     stdenv = stdenv_32bit;
     wine-staging = pkgsi686Linux.wine-staging;
