From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] immersed: version each platform independently
Date: Fri, 30 Oct 2026 18:57:58 +0000
Message-ID: <581080.patch.2d62d1d474f1@nixpkgs.nixlore.dev>
In-Reply-To: <581080@nixpkgs.nixlore.dev>
References: <581080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581080/commits/2d62d1d474f12b87572f29e430afb64be37f6fb3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux x86_64, Linux aarch64 and macOS builds are released separately
and carry different versions, so track the version per source.

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/im/immersed/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
index dd97389eea7d..658c3589c552 100644
--- a/pkgs/by-name/im/immersed/package.nix
+++ b/pkgs/by-name/im/immersed/package.nix
@@ -7,24 +7,29 @@
 }:
 let
   pname = "immersed";
-  version = "11.0.0";
 
-  sources = lib.mapAttrs (_: fetchurl) {
+  sources = {
     x86_64-linux = {
+      version = "11.0.0";
       url = "https://web.archive.org/web/20260306043741/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
       hash = "sha256-GbckZ/WK+7/PFQvTfUwwePtufPKVwIwSPh+Bo/cG7ko=";
     };
     aarch64-linux = {
+      version = "10.3.2";
       url = "https://web.archive.org/web/20260306043741/https://static.immersed.com/dl/Immersed-aarch64.AppImage";
       hash = "sha256-3BokV30y6QRjE94K7JQ6iIuQw1t+h3BKZY+nEFGTVHI=";
     };
     aarch64-darwin = {
+      version = "22.0.0";
       url = "https://web.archive.org/web/20260306043741/https://static.immersed.com/dl/Immersed.dmg";
       hash = "sha256-L5nrkchXD1NIQCknYHVhBWbVJVkkHvKaDjuk9qiY340=";
     };
   };
 
-  src = sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+  source = sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+
+  inherit (source) version;
+  src = fetchurl { inherit (source) url hash; };
 
   meta = {
     description = "VR coworking platform";
