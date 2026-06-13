From: "voidwalter" <voidwalter@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgs: zen-notes: move __structuredAttrs to overrideAttrs
Date: Sat, 13 Jun 2026 09:29:51 +0000
Message-ID: <531304.patch.c25f5c5a866f@nixpkgs.nixlore.dev>
In-Reply-To: <531304@nixpkgs.nixlore.dev>
References: <531304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531304/commits/c25f5c5a866f4d2a990df2500743fc8d2da2cb3e
X-GitHub-Login: elyrisai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zen-notes/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zen-notes/package.nix b/pkgs/by-name/ze/zen-notes/package.nix
index 0f3f6f8e7556..913d6eac087f 100644
--- a/pkgs/by-name/ze/zen-notes/package.nix
+++ b/pkgs/by-name/ze/zen-notes/package.nix
@@ -16,13 +16,12 @@ let
   appimage-opts = {
     inherit pname version src;
     extraPkgs = pkgs: [ ];
-
-    __structuredAttrs = true;
   };
 
 in
 (appimageTools.wrapType2 appimage-opts).overrideAttrs (old: {
   strictDeps = true;
+  __structuredAttrs = true;
 
   meta = with lib; {
     description = "Keyboard-first local Markdown notes with Vim motions, diagrams, and MCP integration";
