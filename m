From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Mon, 04 May 2026 07:57:05 +0000
Message-ID: <482329.rc3180100503@nixpkgs.nixlore.dev>
In-Reply-To: <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.patch.73c44f28fcf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3180100503
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -534,6 +545,10 @@ in
>            recommendedProxySettings = true;
>          };
>  
> +        locations."/static/admin" = {
> +          root = "${cfg.backendPackage}/share/static";
> +        };
> +

```suggestion
        locations."/static/" = {
          alias = "${cfg.backendPackage}/share/static/";
        };

```

I was wrong, you need to use alias and not root.
