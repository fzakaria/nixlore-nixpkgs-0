From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scenic-view: mark broken on aarch64-linux
Date: Thu, 22 Jan 2026 21:47:34 +0000
Message-ID: <482815.patch.7a1362dd36c3@nixpkgs.nixlore.dev>
In-Reply-To: <482815@nixpkgs.nixlore.dev>
References: <482815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482815/commits/7a1362dd36c3b6ea55a80944c6913722e11b85dd
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenic-view/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scenic-view/package.nix b/pkgs/by-name/sc/scenic-view/package.nix
index f06d1184f753..ff33518da51a 100644
--- a/pkgs/by-name/sc/scenic-view/package.nix
+++ b/pkgs/by-name/sc/scenic-view/package.nix
@@ -84,7 +84,8 @@ stdenv.mkDerivation rec {
   desktopItems = [ desktopItem ];
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
+    broken =
+      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "JavaFx application to visualize and modify the scenegraph of running JavaFx applications";
     mainProgram = "scenic-view";
     longDescription = ''
