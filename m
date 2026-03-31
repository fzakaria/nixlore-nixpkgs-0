From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] librechat: migrate to finalAttrs
Date: Tue, 31 Mar 2026 14:10:17 +0000
Message-ID: <505363.patch.8b1a62907de9@nixpkgs.nixlore.dev>
In-Reply-To: <505363@nixpkgs.nixlore.dev>
References: <505363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505363/commits/8b1a62907de90d3f2d18cfd68bd26fddb0e1d509
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95b9dc0e54811be395467ce54a7c75114b9d6207)
---
 pkgs/by-name/li/librechat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index dbd1e50b25d7..6cdfe23ca571 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -8,14 +8,14 @@
   nix-update-script,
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
 
@@ -79,4 +79,4 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [ niklaskorz ];
     mainProgram = "librechat-server";
   };
-}
+})
