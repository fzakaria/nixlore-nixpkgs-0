From: "danielpza" <danielpza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add openFirewall option
Date: Wed, 18 Mar 2026 02:17:42 +0000
Message-ID: <500388.rc2950474227@nixpkgs.nixlore.dev>
In-Reply-To: <500388.rc2945297108@nixpkgs.nixlore.dev>
References: <500388@nixpkgs.nixlore.dev> <500388.rc2945297108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500388#discussion_r2950474227
X-GitHub-Login: danielpza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -392,6 +400,15 @@ in
> [...]
> +
> +    assertions = [
> +      {
> +        assertion = cfg.openFirewall -> cfg.settings ? server.port;
> +        message = "services.searx.settings.server.port must be set when openFirewall is enabled.";
> +      }
> +    ];
>    };

Updated in https://github.com/NixOS/nixpkgs/compare/57ca943ab1cc360cbe80173c8dc69fc3ac756c74..ae7e362967ff1ba2451c17cd59380ff7fa639a7f
