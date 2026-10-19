From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wechat: add update script; 4.1.13.8 -> 4.1.13.26; 4.1.13.59-269627 -> 4.1.15.55-270135 (darwin)
Date: Mon, 19 Oct 2026 04:46:06 +0000
Message-ID: <574719.rc4310402930@nixpkgs.nixlore.dev>
In-Reply-To: <574719.patch.a1b2eaf6387f@nixpkgs.nixlore.dev>
References: <574719@nixpkgs.nixlore.dev> <574719.patch.a1b2eaf6387f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574719#discussion_r4310402930
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
> @@ -20,47 +23,32 @@ let
> [...]
>    inherit pname meta;
> -  inherit (sources.${system} or (throw "Unsupported system: ${system}")) version src;
> +  inherit (source) version;
> +  src =
> +    if isDarwin then
> +      fetchurl source.src
> +    else
> +      fetchurl {

Add a brief comment on why we would want this.
