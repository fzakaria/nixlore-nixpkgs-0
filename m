From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 07:44:36 +0000
Message-ID: <568938.rc4691820342@nixpkgs.nixlore.dev>
In-Reply-To: <568938.rc4596747864@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.rc4596747864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4691820342
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/reverse-proxy.nix b/nixos/modules/services/networking/liberaforms/reverse-proxy.nix
> @@ -0,0 +1,182 @@
> [...]
> +        description = ''
> +          Whether to enable SSL for the reverse proxy.
> +
> +          This is required when using `services.liberaforms.reverseProxy.enable = true`.
> +        '';
> +      };
> +      webserver = lib.mkOption {
> +        type = lib.types.attrTag {

I think supporting both is nice since some people may not want to use nginx. Other services (like misskey, which I [adapted this from](https://github.com/NixOS/nixpkgs/blob/41dcf649ff4de90809046a42356a20d0ded472c1/nixos/modules/services/web-apps/misskey.nix#L231)) do this as well. But I can see how this complicates things, so I'll remove it. We can always bring it back if needed.
