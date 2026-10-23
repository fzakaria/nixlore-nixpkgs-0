From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 2.0.4 -> 2.1.0, use finalAttrs, add versionCheck
Date: Fri, 23 Oct 2026 16:00:48 +0000
Message-ID: <577893.rc4361543821@nixpkgs.nixlore.dev>
In-Reply-To: <577893.rc4361076939@nixpkgs.nixlore.dev>
References: <577893@nixpkgs.nixlore.dev> <577893.rc4361076939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577893#discussion_r4361543821
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
> @@ -32,16 +33,19 @@ buildGoModule rec {
> [...]
> +  vendorHash = "sha256-KPZzFrI9mhe152et9/VGamUCNMbpVlNF2c5VaPQWwz4=";
>  
>    doCheck = false;
>  
>    ldflags = [
> -    "-X github.com/hashicorp/consul/version.GitDescribe=v${version}"
> -    "-X github.com/hashicorp/consul/version.Version=${version}"
> +    "-X github.com/hashicorp/consul/version.GitDescribe=${finalAttrs.src.tag}"

Regarding changelog, that is only relevant when comparing releases and a lot of other packages use `finalAttrs.src.tag` this way (I was recently criticized in a PR review by @SuperSandro2000 for not using `finalAttrs.src.tag`).

But I can of course change it, I am just curious.

EDIT: I just checked. With `ldflags` gone and the `meta` part evaluated lazily, nothing breaks when overriding `src` and building (rev, tarball, local path). It only breaks if `meta` is evaluated, e.g. by `config.checkMeta = true`.
