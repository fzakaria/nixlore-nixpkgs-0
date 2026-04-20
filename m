From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: apply #4201 for regression in `script` and update patches
Date: Mon, 20 Apr 2026 00:09:15 +0000
Message-ID: <509485.rc3107733879@nixpkgs.nixlore.dev>
In-Reply-To: <509485.rc3075781548@nixpkgs.nixlore.dev>
References: <509485@nixpkgs.nixlore.dev> <509485.rc3075781548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509485#discussion_r3107733879
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -58,11 +58,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Fix compile of 2.42+ on Darwin.
>      # https://lore.kernel.org/util-linux/CAEUYr6ZjVX1bd-xcBGtFN_ZYwQnXDYsw7d1-7sTpF2BbgfrR+g@mail.gmail.com/T/#u
> -    ./include-correct-struct-statfs-header.patch
> +    # Different fix than originally proposed; we just don't compile that file on Darwin now and the previous patch was able to be reverted.
> +    # See: https://github.com/util-linux/util-linux/commit/6ccf20d2fd8e45eed70bd1b915c0d16f646bf133
> +    (fetchurl {
> +      name = "pidfd-utils-linux-only.patch";
> +      url = "https://github.com/util-linux/util-linux/commit/afdade4a3d8e4e6070343c5576470c575719b81f.patch";

```diff
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 83f08f36dcc5..46155e9227eb 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   autoconf,
   automake116x,
@@ -60,32 +61,32 @@ stdenv.mkDerivation (finalAttrs: {
     # https://lore.kernel.org/util-linux/CAEUYr6ZjVX1bd-xcBGtFN_ZYwQnXDYsw7d1-7sTpF2BbgfrR+g@mail.gmail.com/T/#u
     # Different fix than originally proposed; we just don't compile that file on Darwin now and the previous patch was able to be reverted.
     # See: https://github.com/util-linux/util-linux/commit/6ccf20d2fd8e45eed70bd1b915c0d16f646bf133
-    (fetchurl {
+    (fetchpatch {
       name = "pidfd-utils-linux-only.patch";
       url = "https://github.com/util-linux/util-linux/commit/afdade4a3d8e4e6070343c5576470c575719b81f.patch";
-      hash = "sha256-EnHsIhU6jaS4Qm+kQMP2an7Ay08nKbIO0MbU7Y2pwkU=";
+      hash = lib.fakeHash;
     })

     # Musl does not define AT_HANDLE_FID, hard-code it if left undefined.
     # https://github.com/util-linux/util-linux/pull/4203
-    (fetchurl {
+    (fetchpatch {
       name = "fix-musl-nsenter.patch";
       url = "https://github.com/util-linux/util-linux/commit/000aff333e5c3a23967280cb0d6451fbbfc9c91b.patch";
-      hash = "sha256-6K3jRr2RsAfHnweBOlMn2F0h8hD3xjZobJ1pSlCQHw8=";
+      hash = lib.fakeHash;
     })

     # `script` is broken with options after non-option args and has new memory leaks
     # https://lore.kernel.org/util-linux/adi3573O-5gr9m2q@per.namespace.at/T/#t
     # https://github.com/util-linux/util-linux/pull/4201
-    (fetchurl {
+    (fetchpatch {
       name = "script-fix-backwards-compat.patch";
       url = "https://github.com/util-linux/util-linux/commit/70507ab9eaed10b8dd77b77d4ea25c11ee726bed.patch";
-      hash = "sha256-PpFtv8XOK36npCVSvdgKcxGQmkJtgdyMmlN+4yQuWS8=";
+      hash = lib.fakeHash;
     })
-    (fetchurl {
+    (fetchpatch {
       name = "script-fix-memory-leaks.patch";
       url = "https://github.com/util-linux/util-linux/commit/2f1c12a49500ca7ed9c3d5e80664c1622925456b.patch";
-      hash = "sha256-9ZwA6sZwM1rQDoxV5x1KHLWxsFpI5CGWJqubtdEHj/I=";
+      hash = lib.fakeHash;
     })
   ];
```

```
$ nix-build -A util-linuxMinimal
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'util-linux-minimal-2.42'
         whose name attribute is located at /home/numinit/projects/nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:11

       … while evaluating attribute 'patches' of derivation 'util-linux-minimal-2.42'
         at /home/numinit/projects/nix/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:615:19:
          614|
          615|           inherit patches;
             |                   ^
          616|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /home/numinit/projects/nix/nixpkgs/lib/customisation.nix:445:7:
          444|     // {
          445|       drvPath =
             |       ^
          446|         assert condition;
```

So I still maintain the `fetchurl` is the best solution.
