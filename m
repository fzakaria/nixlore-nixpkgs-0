From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] librechat: migrate to finalAttrs
Date: Sat, 07 Mar 2026 20:36:45 +0000
Message-ID: <497688.patch.95b9dc0e5481@nixpkgs.nixlore.dev>
In-Reply-To: <497688@nixpkgs.nixlore.dev>
References: <497688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497688/commits/95b9dc0e54811be395467ce54a7c75114b9d6207
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librechat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index ff9088cdf25b..2aace8ec85e9 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -10,14 +10,14 @@
   nixosTests,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "librechat";
   version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "danny-avila";
     repo = "LibreChat";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DTmb9J2nsMy6f+V6BgRtFgpTwOi9OQnvikSx4QZQ0HI=";
   };
 
@@ -87,4 +87,4 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [ niklaskorz ];
     mainProgram = "librechat-server";
   };
-}
+})
