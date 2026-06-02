From: "chpohl" <chpohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 09:01:00 +0000
Message-ID: <526088.rc3339958736@nixpkgs.nixlore.dev>
In-Reply-To: <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3339958736
X-GitHub-Login: chpohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisearch/package.nix b/pkgs/by-name/re/redisearch/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +}:
> +
> +let
> +  # ScalableVectorSearch requires a custom patched version of toml++.
> +  # https://github.com/intel/ScalableVectorSearch/blob/main/cmake/patches/tomlplusplus_v330.patch
> +  tomlplusplus' = (
> +    tomlplusplus.overrideAttrs (final: prev: { patches = prev.patches ++ [ ./tomlplusplus.patch ]; })
> +  );

The tomlplusplus.patch targets v3.3.0 (file path include/toml++/impl/make_node.hpp, specific code at line 134). nixpkgs currently has tomlplusplus 3.4.0 which likely has different code at that location. SVS specifically requires v3.3.0 with their vendor patch.

Suggested fix: Fetch tomlplusplus v3.3.0 directly and apply the patch from the RediSearch source tree:
```suggestion
tomlplusplusSource = applyPatches {
  src = fetchFromGitHub {
    owner = "marzer";
    repo = "tomlplusplus";
    tag = "v3.3.0";
    hash = "sha256-INX8TOEumz4B5coSxhiV7opc3rYJuQXT2k1BJ3Aje1M=";
  };
  patches = [
    "${redisearchSrc}/deps/VectorSimilarity/deps/ScalableVectorSearch/cmake/patches/tomlplusplus_v330.patch"
  ];
};
```
This avoids maintaining a separate patch copy and guarantees the correct tomlplusplus version.
