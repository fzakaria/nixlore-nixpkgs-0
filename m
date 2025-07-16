From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeDarwinBundle: fix `lib.generators.toPlist` calls for deprecation
Date: Wed, 16 Jul 2025 22:24:44 +0000
Message-ID: <425943.patch.47774411ccb6@nixpkgs.nixlore.dev>
In-Reply-To: <425943@nixpkgs.nixlore.dev>
References: <425943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425943/commits/47774411ccb69b5ec7620228063bd221fe0ded19
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
index 9cf7ab277406..9da8304b7311 100644
--- a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
+++ b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  pListText = lib.generators.toPlist { } {
+  pListText = lib.generators.toPlist { escape = true; } {
     CFBundleDevelopmentRegion = "English";
     CFBundleExecutable = "$name";
     CFBundleIconFile = "$icon";
