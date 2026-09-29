From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] kitty: 0.48.2 -> 0.49.0
Date: Tue, 29 Sep 2026 21:30:34 +0000
Message-ID: <567503.c5899334057@nixpkgs.nixlore.dev>
In-Reply-To: <567503@nixpkgs.nixlore.dev>
References: <567503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567503#issuecomment-5899334057
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this by pulling in newer shader-slang only for kitty. I can apply and push here if this works for others.

```diff
diff --git i/pkgs/by-name/ki/kitty/package.nix w/pkgs/by-name/ki/kitty/package.nix
index bbcf968e2eaf..a4af233acb2a 100644
--- i/pkgs/by-name/ki/kitty/package.nix
+++ w/pkgs/by-name/ki/kitty/package.nix
@@ -49,6 +49,21 @@
   shader-slang,
 }:
 
+let
+  shader-slang' = shader-slang.overrideAttrs (
+    finalAttrs: previousAttrs: {
+      version = "2026.18";
+      src = fetchFromGitHub {
+        owner = "shader-slang";
+        repo = "slang";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-GlXTDfC6BLENmrzBceJGZIP4FU5ItqtyoxmbnFZ5fdQ=";
+        fetchSubmodules = true;
+      };
+      cmakeFlags = previousAttrs.cmakeFlags ++ [ (lib.cmakeBool "SLANG_ENABLE_DXIL" false) ];
+    }
+  );
+in
 with python3Packages;
 buildPythonApplication rec {
   pname = "kitty";
@@ -115,7 +130,7 @@ buildPythonApplication rec {
     go_1_26
     fontconfig
     makeBinaryWrapper
-    shader-slang
+    shader-slang'
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     imagemagick
@@ -297,7 +312,7 @@ buildPythonApplication rec {
       lib.makeBinPath [
         imagemagick
         ncurses.dev
-        shader-slang
+        shader-slang'
       ]
     }"

```
