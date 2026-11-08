From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.16.0 -> 18.18.1
Date: Sun, 08 Nov 2026 02:44:11 +0000
Message-ID: <584803.patch.43c51fe5d9dd@nixpkgs.nixlore.dev>
In-Reply-To: <584803@nixpkgs.nixlore.dev>
References: <584803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584803/commits/43c51fe5d9dd8860640c8c3f7ecb4bedb4ca2fe4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v18.18.1
---
 pkgs/by-name/om/omp/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index c651ae83a54f..2b959bd23e56 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -15,10 +15,12 @@
   libopus,
   alsa-lib,
   libpulseaudio,
+  oniguruma,
   pipewire,
   darwin,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  zstd,
   nix-update-script,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
 }:
@@ -32,7 +34,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.16.0";
+  version = "18.18.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,17 +43,20 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hnb0yuRuuBY/DK+bLUNKFQkmBfPfAN67xOrycDL6OmA=";
+    hash = "sha256-vMdG/xSsGezg1gQcUP0brpnt5P6cRPzd/dKaaZ+5i0s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-YSPBniKcmTXhcI5A8tO90AyrBkY3J2PYlmVlDDnJlHU=";
+    hash = "sha256-CZAYhipisqfbsFn4181iBdMrQCccvDWcu2yCFQ/TERw=";
   };
 
   postPatch = ''
     substituteInPlace packages/coding-agent/src/cli.ts \
       --replace-fail 'if (Bun.semver.order(Bun.version, MIN_BUN_VERSION) < 0)' 'if (false)'
+
+    substituteInPlace Cargo.toml \
+      --replace-fail 'rust-version = "1.101"' 'rust-version = "1.99"'
   '';
 
   # required until https://github.com/NixOS/nixpkgs/issues/255890 & https://github.com/NixOS/nixpkgs/issues/335534 are fixed
@@ -91,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-u8qDMkrSWO/OGLmQhqq9Cf/vQCYWGxTIU7y4VMFxTIU=";
+    outputHash = "sha256-QHMZY+VSqfflE7N5B0xowLn6zAdqD/spjUm36XtUNwU=";
     outputHashMode = "recursive";
   };
 
@@ -113,6 +118,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libopus
+    oniguruma
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ]
   ++ lib.optionals pipewireSupport [ pipewire ];
