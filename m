From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sun, 10 Aug 2025 14:14:41 +0000
Message-ID: <432051.c3172664124@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172664124
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jacobeulogio if your change looks something along

```diff
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 90868aea81..672c0bdcee 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   buildGoModule,
+  autoPatchelfHook,
   bun,
   fetchFromGitHub,
   models-dev,
@@ -24,7 +26,7 @@
     "x86_64-linux" = "bun-linux-x64";
   };
 in
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
   version = "0.4.1";
   src = fetchFromGitHub {
@@ -108,6 +110,7 @@
   };

   nativeBuildInputs = [
+    autoPatchelfHook
     bun
     models-dev
   ];
```

then I think everything is ok.
