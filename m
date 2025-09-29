From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: fix build on non-glibc
Date: Mon, 29 Sep 2025 15:24:06 +0000
Message-ID: <447166.c3347632128@nixpkgs.nixlore.dev>
In-Reply-To: <447166@nixpkgs.nixlore.dev>
References: <447166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447166#issuecomment-3347632128
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh, that doesn't seem great… what about musl with GCC 15?

No difference, same error as without:

```
src/time.c:731:3: error: unknown type name '__sighandler_t'; did you mean 'sighandler_t'?
  731 |   __sighandler_t interrupt_signal, quit_signal;
      |   ^~~~~~~~~~~~~~
      |   sighandler_t
```

I verified gcc15 like this:

```diff
diff --git a/pkgs/by-name/ti/time/package.nix b/pkgs/by-name/ti/time/package.nix
index af26954c2c57..193a0c4cf4c6 100644
--- a/pkgs/by-name/ti/time/package.nix
+++ b/pkgs/by-name/ti/time/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  stdenv,
+  gcc15Stdenv,
   fetchpatch,
   fetchurl,
 }:

-stdenv.mkDerivation (finalAttrs: {
+gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "time";
   version = "1.9";
```
