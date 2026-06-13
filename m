From: "voidwalter" <voidwalter@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zen-notes: fix lint errors (strictDeps, structuredAttrs)
Date: Sat, 13 Jun 2026 09:29:50 +0000
Message-ID: <531304.patch.712d7c6b2cba@nixpkgs.nixlore.dev>
In-Reply-To: <531304@nixpkgs.nixlore.dev>
References: <531304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531304/commits/712d7c6b2cbae3b1523ed4ad0e2e584955153f62
X-GitHub-Login: elyrisai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zen-notes/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zen-notes/package.nix b/pkgs/by-name/ze/zen-notes/package.nix
index b171af16f492..0f3f6f8e7556 100644
--- a/pkgs/by-name/ze/zen-notes/package.nix
+++ b/pkgs/by-name/ze/zen-notes/package.nix
@@ -15,12 +15,15 @@ let
 
   appimage-opts = {
     inherit pname version src;
-    extraPkgs = pkgs: [
-    ];
+    extraPkgs = pkgs: [ ];
+
+    __structuredAttrs = true;
   };
 
 in
 (appimageTools.wrapType2 appimage-opts).overrideAttrs (old: {
+  strictDeps = true;
+
   meta = with lib; {
     description = "Keyboard-first local Markdown notes with Vim motions, diagrams, and MCP integration";
     homepage = "https://github.com/ZenNotes/zennotes";
