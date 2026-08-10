From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: support darwin, add schrobingus as maintainer
Date: Mon, 10 Aug 2026 21:52:26 +0000
Message-ID: <551264.rc3753672892@nixpkgs.nixlore.dev>
In-Reply-To: <551264.patch.67de46094a0b@nixpkgs.nixlore.dev>
References: <551264@nixpkgs.nixlore.dev> <551264.patch.67de46094a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551264#discussion_r3753672892
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
> @@ -132,6 +138,56 @@ stdenv.mkDerivation (finalAttrs: {
>      unzip -o ${finalAttrs.passthru.assets.openmusic} -d $sourceRoot/data
>      unzip -o ${finalAttrs.passthru.assets.opensfx} -d $sourceRoot/data
>      unzip -o ${finalAttrs.passthru.assets.title-sequences} -d $sourceRoot/data/sequence
> +  ''
> +  + lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $sourceRoot/build/object $sourceRoot/build/sequence

```suggestion
    mkdir -p $sourceRoot/build/{object,sequence}
```
