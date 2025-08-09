From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sat, 09 Aug 2025 07:46:50 +0000
Message-ID: <432051.c3170467732@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3170467732
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> probably need to wait until upstream merges this [sst/opencode#1546](https://github.com/sst/opencode/pull/1546)

Reading through the above mentioned issue, the error isn't identical. I'm wondering if the missing `libstdc++.so.6` shared object is caused by using `stdenvNoCC.mkDerivatotion` instead of `stdenv.mkDerivation`. I'm on `aarch64-darwin` and there everything works fine. @christo-auer could you check if applying this patch fixes things?

```diff
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 90868aea81..4b2b23ed13 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   buildGoModule,
   bun,
@@ -24,7 +25,7 @@
     "x86_64-linux" = "bun-linux-x64";
   };
 in
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
   version = "0.4.1";
   src = fetchFromGitHub {

```
