From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 2.0.4 -> 2.1.0, use finalAttrs, add versionCheck
Date: Fri, 23 Oct 2026 17:31:43 +0000
Message-ID: <577893.rc4362425304@nixpkgs.nixlore.dev>
In-Reply-To: <577893.rc4361076939@nixpkgs.nixlore.dev>
References: <577893@nixpkgs.nixlore.dev> <577893.rc4361076939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577893#discussion_r4362425304
X-GitHub-Login: nh2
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

@skowalak Sounds good to me, and that cleanup is good. I was primarily scared by breaking eval for downstream overriding users. If `meta` isn't evaluated during normal usage, and the rest of nixpkgs does it this way, it seems like a good idea to do it the nixpkgs way, and make changes everywhere instead only consul if we find that a better weay is possible.

So code LGTM.

Could you put the info that upstream dropped `GitDescribe` into the commit message though, so that a version upgrade doesn't surprise-eradicate it? Ideally even linking the commit that dropped it to make it easy to validate.
