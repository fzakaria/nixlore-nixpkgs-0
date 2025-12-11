From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjs: 128.0-unstable-2025-09-15 -> 128.1
Date: Thu, 11 Dec 2025 12:06:00 +0000
Message-ID: <469884.patch.31a7bc9c59be@nixpkgs.nixlore.dev>
In-Reply-To: <469884@nixpkgs.nixlore.dev>
References: <469884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469884/commits/31a7bc9c59bed269a496fd153260eb42e532d96a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cjs/compare/1f39576bafe6bc05bce960e590dc743dd7990e39...128.1
---
 pkgs/by-name/cj/cjs/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cj/cjs/package.nix b/pkgs/by-name/cj/cjs/package.nix
index 173d92bab441..42a63daa43ac 100644
--- a/pkgs/by-name/cj/cjs/package.nix
+++ b/pkgs/by-name/cj/cjs/package.nix
@@ -17,18 +17,15 @@
   libxml2,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cjs";
-  version = "128.0-unstable-2025-09-15";
+  version = "128.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cjs";
-    # Backport fixes to support GLib 2.86.0 typelibs
-    # nixpkgs-update: no auto update
-    # https://github.com/linuxmint/cjs/issues/130
-    rev = "1f39576bafe6bc05bce960e590dc743dd7990e39";
-    hash = "sha256-drKLaTZLIZfPIhcVcCAB48PdM2b0GNLe5xrHGBysVmM=";
+    tag = finalAttrs.version;
+    hash = "sha256-YJwzFKEOnwBTJUPagXk1PCYmQqVqr7Zu7aVaJCPgirU=";
   };
 
   outputs = [
@@ -88,4 +85,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     teams = [ lib.teams.cinnamon ];
   };
-}
+})
