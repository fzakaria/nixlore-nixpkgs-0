From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Fri, 14 Nov 2025 00:02:47 +0000
Message-ID: <428369.rc2525301012@nixpkgs.nixlore.dev>
In-Reply-To: <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2525301012
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -21,25 +23,61 @@
> [...]
> +    ''}
> +
> +    # Manually apply the patches, that would have been applied to the downloaded source
> +    # We need to do that here, because in the cpmSourceCache we don't know about these patches yet
> +    patch -d $sourceRoot/cpm_source_cache/imgui/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/imgui-emscripten.patch
> +    patch -d $sourceRoot/cpm_source_cache/imgui/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/imgui-loader.patch
> +    patch -d $sourceRoot/cpm_source_cache/ppqsort/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/ppqsort-nodebug.patch
> +  '';

```suggestion
  postUnpack =
    # Copy the CPM source cache to a directory where cpm expects it
    ''
      mkdir -p $sourceRoot/cpm_source_cache
      cp -r --no-preserve=mode ${cpmSourceCache}/. $sourceRoot/cpm_source_cache
    ''
   # Darwin's sandbox requires explicit write permissions for CPM to manage the cache
    + lib.optionalString stdenv.hostPlatform.isDarwin ''
      chmod -R u+w $sourceRoot/cpm_source_cache
    ''
    # Manually apply the patches, that would have been applied to the downloaded source
    # We need to do that here, because in the cpmSourceCache we don't know about these patches yet
    + ''
      patch -d $sourceRoot/cpm_source_cache/imgui/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/imgui-emscripten.patch
      patch -d $sourceRoot/cpm_source_cache/imgui/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/imgui-loader.patch
      patch -d $sourceRoot/cpm_source_cache/ppqsort/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/ppqsort-nodebug.patch
    '';
```
Nit: It's better to leave comments out of nix strings. They can then be changed without causing any rebuilds.
