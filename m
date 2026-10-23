From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 2.0.4 -> 2.1.0, use finalAttrs, add versionCheck
Date: Fri, 23 Oct 2026 21:19:12 +0000
Message-ID: <577893.rc4364319826@nixpkgs.nixlore.dev>
In-Reply-To: <577893.rc4361076939@nixpkgs.nixlore.dev>
References: <577893@nixpkgs.nixlore.dev> <577893.rc4361076939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577893#discussion_r4364319826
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

Done
