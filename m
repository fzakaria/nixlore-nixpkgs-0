From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jwm: modernize derivation
Date: Wed, 18 Feb 2026 19:53:28 +0000
Message-ID: <491851.patch.5a8f01795706@nixpkgs.nixlore.dev>
In-Reply-To: <491851@nixpkgs.nixlore.dev>
References: <491851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491851/commits/5a8f01795706694f622237da0ff7e337abd7b8ab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jw/jwm/package.nix b/pkgs/by-name/jw/jwm/package.nix
index e1c9c32e4e30..a7fa4ef9f5c4 100644
--- a/pkgs/by-name/jw/jwm/package.nix
+++ b/pkgs/by-name/jw/jwm/package.nix
@@ -27,14 +27,14 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jwm";
   version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "joewing";
     repo = "jwm";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-odGqHdm8xnjEcXmpKMy51HEhbjcROLL3hRSdlbmTr2g=";
   };
 
@@ -86,4 +86,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.romildo ];
     mainProgram = "jwm";
   };
-}
+})
