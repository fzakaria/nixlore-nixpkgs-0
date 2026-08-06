From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.10.0 -> 2.11.0
Date: Thu, 06 Aug 2026 08:59:27 +0000
Message-ID: <549717.rc3727361640@nixpkgs.nixlore.dev>
In-Reply-To: <549717.patch.52bc9ef07e49@nixpkgs.nixlore.dev>
References: <549717@nixpkgs.nixlore.dev> <549717.patch.52bc9ef07e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549717#discussion_r3727361640
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    zigBuildFlags = [
>      "--system"
> -    "zig-system-dir"
> +    "/build/source/zig-system-dir"

Please don't hardcode `/build` here. This will break when changing the [`sandbox-build-dir`](https://nix.dev/manual/nix/2.35/command-ref/conf-file.html#conf-sandbox-build-dir) setting in `nix.conf`.

Instead, you could move the `postPatch` stuff into a separate `runCommand` derivation and use that here, so you get an absolute path into the nix store.

Not sure though why we need to extract these files manually anyway, looks like other packages (like `zig-zlint` for example) just do

```nix
  postConfigure = ''
    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
  '';
```

but for some reason I couldn't get this to work here
