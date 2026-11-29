From: "Aras14HD" <Aras14HD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/automx2: add domains option
Date: Sun, 29 Nov 2026 12:30:43 +0000
Message-ID: <594550.rc4731384866@nixpkgs.nixlore.dev>
In-Reply-To: <594550.rc4731099921@nixpkgs.nixlore.dev>
References: <594550@nixpkgs.nixlore.dev> <594550.rc4731099921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594550#discussion_r4731384866
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
> @@ -19,11 +27,11 @@ in
>          "automx2"
>        ] { };
>  
> -      domain = lib.mkOption {
> -        type = lib.types.str;
> -        example = "example.com";
> +      domains = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

`domains` being empty just means, that there will be no nginx configs set. It doesn't stop the service from working, though it also doesn't make much sense to do that, since nginx will still be enabled.

I don't think as it is right now, anybody needs the warning, as if they just enable the service, it'll fail to build and point towards this option.
