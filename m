From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_latest.nodejs: 24.9.0 -> 24.10.0
Date: Thu, 09 Oct 2025 12:03:05 +0000
Message-ID: <450227.r3318632888@nixpkgs.nixlore.dev>
In-Reply-To: <450227@nixpkgs.nixlore.dev>
References: <450227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450227#pullrequestreview-3318632888
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The following patch is required to fix Darwin build:

```diff
diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 02d0afc6cc7d..7fc37472becd 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -17,7 +17,7 @@ let
 
   gypPatches =
     if stdenv.buildPlatform.isDarwin then
-      callPackage ./gyp-patches.nix { patch_tools_catch_oserror = false; }
+      callPackage ./gyp-patches.nix { patch_tools_catch_oserror = false; patch_npm_catch_oserror = false; }
       ++ [
         ./gyp-patches-set-fallback-value-for-CLT.patch
       ]
```
