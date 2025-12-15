From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lx-music-desktop: 2.11.0 -> 2.12.0
Date: Mon, 15 Dec 2025 01:31:25 +0000
Message-ID: <470888.patch.a7e30d8656d1@nixpkgs.nixlore.dev>
In-Reply-To: <470888@nixpkgs.nixlore.dev>
References: <470888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470888/commits/a7e30d8656d1f879aebdee195236a801577f8b07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c7e0151a57837861ff034548dc29bc97429ea71)
---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index fe5945404505..a6539793f2b2 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -8,22 +8,22 @@
 
   makeWrapper,
 
-  electron_36,
+  electron_37,
   commandLineArgs ? "",
 }:
 
 let
-  electron = electron_36;
+  electron = electron_37;
 in
 buildNpmPackage rec {
   pname = "lx-music-desktop";
-  version = "2.11.0";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "lyswhut";
     repo = "lx-music-desktop";
     tag = "v${version}";
-    hash = "sha256-NMj8rb5PAejT1HCE5nxi2+SS9lFUVdLEqN0id23QjVc=";
+    hash = "sha256-g4QVpymzoRKIq70aRLXGFmUmIpSiXIZThrp8fumBKTQ=";
   };
 
   patches = [
@@ -38,7 +38,7 @@ buildNpmPackage rec {
     makeWrapper
   ];
 
-  npmDepsHash = "sha256-cA9NdHe3lEg8twMLWoeomWgobidZ34TKwdC5rDezZ5g=";
+  npmDepsHash = "sha256-t6I8ch36Yh6N+qZy4/yr/gSyJ3qdyMWss5LbsagEFMQ=";
 
   makeCacheWritable = true;
 
@@ -94,6 +94,6 @@ buildNpmPackage rec {
     platforms = electron.meta.platforms;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "lx-music-desktop";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ starryreverie ];
   };
 }
