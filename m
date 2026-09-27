From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Sun, 27 Sep 2026 13:57:19 +0000
Message-ID: <564893.rc4115605421@nixpkgs.nixlore.dev>
In-Reply-To: <564893.patch.be14653947b6@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev> <564893.patch.be14653947b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#discussion_r4115605421
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
> @@ -31,12 +33,43 @@
> [...]
>    source =
>      sources.${stdenv.hostPlatform.system}
>        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
>    pname = "qq";
> -  inherit (source) version src;
> +  version = source.version;
> +  src = fetchqq {
> +    name = builtins.baseNameOf source.url;

```suggestion
```
