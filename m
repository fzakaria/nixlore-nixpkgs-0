From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:01:52 +0000
Message-ID: <453948.rc2445859028@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.a059b9ff3e6e@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.a059b9ff3e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445859028
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-web/package.nix b/pkgs/by-name/el/element-web/package.nix
> @@ -3,7 +3,8 @@
>    stdenv,
>    jq,
>    element-web-unwrapped,
> -  conf ? { },
> +  config,
> +  conf ? config.element-web.conf or { },

I don’t think we should be using `config` for this. (Not a blocker, because it was like that beforehand – but I’d like to drop this, as you did with `config.aegisub`. OTOH, `conf` is really not a great name for this anyway, so eh…)
