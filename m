From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: use zstd distribution and bump to 2.1.251
Date: Wed, 26 Aug 2026 17:29:11 +0000
Message-ID: <556673.rc3865163939@nixpkgs.nixlore.dev>
In-Reply-To: <556673.patch.a96171f71f0a@nixpkgs.nixlore.dev>
References: <556673@nixpkgs.nixlore.dev> <556673.patch.a96171f71f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556673#discussion_r3865163939
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -29,11 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    url = "${baseUrl}/${finalAttrs.version}/${platformKey}/${platformManifestEntry.binary}";
>      sha256 = platformManifestEntry.checksum;
>    };
>  
> -  dontUnpack = true;
> +  unpackCmd = "unzstd $curSrc -o claude";
> +  sourceRoot = ".";
> +

```suggestion
  dontUnpack = true;
```

We can do the unpacking directly during install
