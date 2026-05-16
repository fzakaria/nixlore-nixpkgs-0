From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] resholve: set `strictDeps` & `__structuredAttrs` to `true` in `mkDerivation`
Date: Sat, 16 May 2026 16:17:09 +0000
Message-ID: <521001.patch.0f408368e154@nixpkgs.nixlore.dev>
In-Reply-To: <521001@nixpkgs.nixlore.dev>
References: <521001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521001/commits/0f408368e154e96528240216200725f0f4005bb0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/resholve-utils.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
index e9350ed08e29..79bf4d2b24d4 100644
--- a/pkgs/development/misc/resholve/resholve-utils.nix
+++ b/pkgs/development/misc/resholve/resholve-utils.nix
@@ -250,6 +250,8 @@ rec {
         ...
       }@args:
       {
+        strictDeps = true;
+        __structuredAttrs = true;
         pname = "${pname}-unresholved";
         passthru = passthru // {
           # needed to resholve in outer drv
@@ -287,8 +289,7 @@ rec {
 
         postFixup = unresholved.postResholve;
 
-        # don't break the metadata...
-        meta = unresholved.meta;
+        inherit (unresholved) meta strictDeps __structuredAttrs;
       };
   };
 }
