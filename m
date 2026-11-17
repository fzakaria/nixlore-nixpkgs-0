From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Tue, 17 Nov 2026 07:52:07 +0000
Message-ID: <568938.rc4596747864@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4596747864
X-GitHub-Login: imincik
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

I am not sure whether supporting both web servers is a good idea here. It adds lot of complexity and can be hard to get right. I suggest to go with Nginx only.
