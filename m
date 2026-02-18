From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jwm-settings-manager: modernize derivation
Date: Wed, 18 Feb 2026 19:53:30 +0000
Message-ID: <491851.patch.9cfccbd47c7e@nixpkgs.nixlore.dev>
In-Reply-To: <491851@nixpkgs.nixlore.dev>
References: <491851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491851/commits/9cfccbd47c7e45500e35729f909df1caa741fed7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwm-settings-manager/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jw/jwm-settings-manager/package.nix b/pkgs/by-name/jw/jwm-settings-manager/package.nix
index ba57e5bae6f7..a6044f76152a 100644
--- a/pkgs/by-name/jw/jwm-settings-manager/package.nix
+++ b/pkgs/by-name/jw/jwm-settings-manager/package.nix
@@ -14,14 +14,14 @@
   which,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jwm-settings-manager";
   version = "2019-01-27";
 
   src = fetchbzr {
-    url = "lp:${pname}";
+    url = "lp:jwm-settings-manager";
     rev = "292";
-    sha256 = "1yqc1ac2pbkc88z7p1qags1jygdlr5y1rhc5mx6gapcf54bk0lmi";
+    hash = "sha256-sVIwFymOXfVMr4XBHHzJtD0vg34Kh3s+QmyuK5gKDPs=";
   };
 
   nativeBuildInputs = [
@@ -55,4 +55,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.romildo ];
   };
-}
+})
