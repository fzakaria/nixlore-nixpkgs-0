From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jan: 0.8.7 -> 0.8.8, add libgpg-error
Date: Sat, 31 Oct 2026 08:25:14 +0000
Message-ID: <581301.patch.c1c38c6d2eed@nixpkgs.nixlore.dev>
In-Reply-To: <581301@nixpkgs.nixlore.dev>
References: <581301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581301/commits/c1c38c6d2eed785fbdb9f4e4f44de116539f7ff6
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 1f2d18f8be50..3d7f183ee0a7 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  version = "0.8.7";
+  version = "0.8.8";
 
   darwin-src = fetchzip {
     url = "https://github.com/janhq/jan/releases/download/v${version}/jan-mac-universal-${version}.zip";
-    hash = "sha256-PCUfCJ5f6xn8yAMff+8byuxmSsyk2EgjmpPbnFWWkrw=";
+    hash = "sha256-nvnEIb3kOxdR0fw8PczriyD1wwiNEQJ+R5QC0U1iQP4=";
   };
 
   linux-src = fetchurl {
     url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
-    hash = "sha256-SzdQGgHNnS5K6qw7uWNS9vffKapWZqz8Mm478zZm9ho=";
+    hash = "sha256-75gxTAIw4wZiNf0ZX/H/32UrhbJku9nd8zf5nQd8kVk=";
   };
 
   appimageContents = appimageTools.extract {
@@ -48,6 +48,8 @@ let
 
     executableName = "Jan-Desktop";
 
+    extraPkgs = pkgs: [ pkgs.libgpg-error ];
+
     extraInstallCommands = ''
       install -Dm444 ${appimageContents}/Jan.desktop -t $out/share/applications
       cp -r ${appimageContents}/usr/share/icons $out/share
