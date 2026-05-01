From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fluxcd: 2.7.5 -> 2.8.6
Date: Fri, 01 May 2026 23:02:56 +0000
Message-ID: <515651.patch.4eecf500567e@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651/commits/4eecf500567e3a47f0c5dacef1c4c7e61b1fc230
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/fluxcd/flux2/releases/tag/v2.8.6

(cherry picked from commit b0b4a0cf56a53cafa2d6757c99bb338271569624)
(cherry picked from commit 51d42037c744b05447716c38cce0b2eb773571c4)
(cherry picked from commit 16dd9ac8f4265081de8c84642ce6beb5f5b6f6b3)
(cherry picked from commit 3dfbbb094a2bcac1036a9a27dba5e75f7cb91b79)
(cherry picked from commit 054bcd40ada56e3b53e0b6e378774e6ca00e6334)
(cherry picked from commit 2ab0c48b03b311eae13fb8abcb1e73c6ea2e3533)
---
 pkgs/by-name/fl/fluxcd/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index 766ba74785ca..8069d47caf01 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   fetchzip,
   installShellFiles,
@@ -9,10 +9,10 @@
 }:
 
 let
-  version = "2.7.5";
-  srcHash = "sha256-vTb1YE73xxCC4GlR6UW5Ibu+ck+N+KKYUg50csb7eUA=";
-  vendorHash = "sha256-AgWDvlXVZXXprWCeoNeAMDb6LeYfa9yG5afc7TNISQs=";
-  manifestsHash = "sha256-CmYuHhEiKxkSRtN+fri2/4ILxpwRy2xGwGqCqcfsQwU=";
+  version = "2.8.6";
+  srcHash = "sha256-pKP4g2pTMYtx/B/Y3ow7tvDdhCSuwbszzeLVXB0W7Bo=";
+  vendorHash = "sha256-VBafft9/AuXaHWvZymy7P9gaSuO8D6IZHfK68Ixp3mI=";
+  manifestsHash = "sha256-h/HR/rJwPWXiuoj9T+LajdsdT4Jo8/EuN+O1I7e9sjI=";
 
   manifests = fetchzip {
     url = "https://github.com/fluxcd/flux2/releases/download/v${version}/manifests.tar.gz";
@@ -21,7 +21,7 @@ let
   };
 in
 
-buildGoModule rec {
+buildGo126Module rec {
   pname = "fluxcd";
   inherit vendorHash version;
 
@@ -79,9 +79,9 @@ buildGoModule rec {
     homepage = "https://fluxcd.io";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      bryanasdev000
       jlesquembre
       ryan4yin
+      stealthybox
     ];
     mainProgram = "flux";
   };
