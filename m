From: "Nico Bellack" <nico@bellack.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roomarranger: 10.3 -> 10.3.1
Date: Tue, 18 Nov 2025 20:10:14 +0000
Message-ID: <462991.patch.c5ead102a59f@nixpkgs.nixlore.dev>
In-Reply-To: <462991@nixpkgs.nixlore.dev>
References: <462991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462991/commits/c5ead102a59f7250fe8afda9f881d51951e2bc1a
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roomarranger/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
index cd033ba01ef6..f785bdacd41d 100644
--- a/pkgs/by-name/ro/roomarranger/package.nix
+++ b/pkgs/by-name/ro/roomarranger/package.nix
@@ -10,6 +10,8 @@
 }:
 
 let
+  version = "10.3.1";
+
   desktopItem = makeDesktopItem {
     type = "Application";
     exec = "roomarranger";
@@ -28,11 +30,11 @@ in
 
 stdenv.mkDerivation {
   pname = "roomarranger";
-  version = "10.3";
+  inherit version;
 
   src = fetchurl {
-    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1030-linux64.tar.gz";
-    hash = "sha256-v9PdWPR9x0lUmqIuTgwBZuyPy/vJLB5XM4eb5y0/SN8=";
+    url = "https://f000.backblazeb2.com/file/rooarr/rooarr${lib.versions.major version}${lib.versions.minor version}${lib.versions.patch version}-linux64.tar.gz";
+    hash = "sha256-J4/IsOH12CutjorGtZzKbL4uFYWd9SXmjNx32Vi5dr0=";
   };
 
   nativeBuildInputs = [
