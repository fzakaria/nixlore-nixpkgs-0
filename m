From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Fri, 02 Oct 2026 09:07:49 +0000
Message-ID: <564893.rc4164328866@nixpkgs.nixlore.dev>
In-Reply-To: <564893.rc4164204265@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev> <564893.rc4164204265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#discussion_r4164328866
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
> @@ -31,12 +34,40 @@
> [...]
>  let
> -  sources = import ./sources.nix { inherit fetchurl; };
> +  fetchqq =
> +    {
> +      url,
> +      hash,
> +    }:
> +    runCommandLocal (baseNameOf url)

Yeah, why? Sorry if this is a silly question. But I really don't know in what situations you'd need `runCommandLocal` instead of always using `runCommand`. The difference between them seems to be only `preferLocalBuild` and `allowSubstitutes`? For special cases it might be needed, but this seems like something determined by external CLI arguments. In what situation would certain operation need it while others doesn't, and it's able to be known when defining in Nix?
