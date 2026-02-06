From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/68] vim-startuptime: refactor
Date: Fri, 06 Feb 2026 21:30:33 +0000
Message-ID: <487760.patch.39898a77ee62@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/39898a77ee62e7f3282362e71dfc8dd2abcd715e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/vi/vim-startuptime/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vim-startuptime/package.nix b/pkgs/by-name/vi/vim-startuptime/package.nix
index 7cd1cf1dcdf0..7cfd276de190 100644
--- a/pkgs/by-name/vi/vim-startuptime/package.nix
+++ b/pkgs/by-name/vi/vim-startuptime/package.nix
@@ -4,12 +4,11 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-let
+
+buildGoModule (finalAttrs: {
   pname = "vim-startuptime";
   version = "1.3.2";
-in
-buildGoModule {
-  inherit pname version;
+
   ldflags = [
     "-s"
     "-w"
@@ -18,7 +17,7 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "rhysd";
     repo = "vim-startuptime";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-d6AXTWTUawkBCXCvMs3C937qoRUZmy0qCFdSLcWh0BE=";
   };
 
@@ -36,4 +35,4 @@ buildGoModule {
     license = lib.licenses.mit;
     mainProgram = "vim-startuptime";
   };
-}
+})
