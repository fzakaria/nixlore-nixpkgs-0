From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim-unsigned: fix build with binutils 2.46
Date: Fri, 22 May 2026 17:18:36 +0000
Message-ID: <523050.rc3290125948@nixpkgs.nixlore.dev>
In-Reply-To: <523050.patch.0ffae4a1decc@nixpkgs.nixlore.dev>
References: <523050@nixpkgs.nixlore.dev> <523050.patch.0ffae4a1decc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523050#discussion_r3290125948
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shim-unsigned/package.nix b/pkgs/by-name/sh/shim-unsigned/package.nix
> @@ -31,6 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Fix build with binutils 2.46.
> +    (fetchpatch2 {
> +      url = "https://github.com/rhboot/shim/commit/b2f18a54f074821431c90bede68ec16c3c34e4c4.patch?full_index=1";
> +      hash = "sha256-0QGqEo5qu3TrG9yqwQLZGuKhgoeReF+RrJzlOVQYDmA=";

```suggestion
      url = "https://github.com/rhboot/shim/commit/c4665d282072df2ed8ab6ae1d5fa0de41e5db02f.patch?full_index=1";
      hash = "sha256-StNHBZ6wa5xMtj3jhtKbxOOCciPfOdtJ/rlh3wmAWzI=";
```
Let's point to the commit that merged and that is in main.

Diff:
```
--- /nix/store/yc0cqbiygyp85wbaqckvd2ka25gmw9l3-b2f18a54f074821431c90bede68ec16c3c34e4c4.patch?full_index=1	1969-12-31 16:00:01.000000000 -0800
+++ /nix/store/s2b8sqr4npjq9x4rfbl9ril803yxdymk-c4665d282072df2ed8ab6ae1d5fa0de41e5db02f.patch?full_index=1	1969-12-31 16:00:01.000000000 -0800
@@ -1,4 +1,4 @@
-From b2f18a54f074821431c90bede68ec16c3c34e4c4 Mon Sep 17 00:00:00 2001
+From c4665d282072df2ed8ab6ae1d5fa0de41e5db02f Mon Sep 17 00:00:00 2001
 From: Luca Boccassi <luca.boccassi@gmail.com>
 Date: Tue, 6 Jan 2026 11:48:13 +0100
 Subject: [PATCH] Fix build with binutils 2.46
```
