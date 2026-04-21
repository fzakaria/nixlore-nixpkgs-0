From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] gnu-config: bump to 2025-07-09 (a2287c3)
Date: Tue, 21 Apr 2026 14:27:22 +0000
Message-ID: <512100.patch.058e1d54ee84@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/058e1d54ee847149b05532f12f12e893f2e6fe28
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 484648c adds the *-apple-ios-simulator triple, needed by
autotools packages (libiconv, pcre2, gnugrep, sqlcipher).
---
 pkgs/by-name/gn/gnu-config/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnu-config/package.nix b/pkgs/by-name/gn/gnu-config/package.nix
index fc52ff2e9b6d..140e09470fea 100644
--- a/pkgs/by-name/gn/gnu-config/package.nix
+++ b/pkgs/by-name/gn/gnu-config/package.nix
@@ -11,23 +11,23 @@
 # files.
 
 let
-  rev = "948ae97ca5703224bd3eada06b7a69f40dd15a02";
+  rev = "a2287c3041a3f2a204eb942e09c015eab00dc7dd";
 
   # Don't use fetchgit as this is needed during Aarch64 bootstrapping
   configGuess = fetchurl {
     name = "config.guess-${builtins.substring 0 7 rev}";
     url = "https://git.savannah.gnu.org/cgit/config.git/plain/config.guess?id=${rev}";
-    hash = "sha256-ZByuPAx0xJNU0+3gCfP+vYD+vhUBp3wdn6yNQsxFtss=";
+    hash = "sha256-UCBc8+xcdhWxf5N6Cle6v07FzQqt49ezzMvl8b+Rp+8=";
   };
   configSub = fetchurl {
     name = "config.sub-${builtins.substring 0 7 rev}";
     url = "https://git.savannah.gnu.org/cgit/config.git/plain/config.sub?id=${rev}";
-    hash = "sha256-/jovMvuv9XhIcyVJ9I2YP9ZSYCTsLw9ancdcL0NZo6Y=";
+    hash = "sha256-JrhS91pjdEg2CpVpMUOffoGL9jFQ6q25uFSENHYo0f0=";
   };
 in
 stdenv.mkDerivation {
   pname = "gnu-config";
-  version = "2024-01-01";
+  version = "2025-07-09";
 
   unpackPhase = ''
     runHook preUnpack
