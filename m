From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lasuite-docs: admin improvements
Date: Tue, 05 May 2026 21:06:10 +0000
Message-ID: <482329.rc3191570431@nixpkgs.nixlore.dev>
In-Reply-To: <482329.rc3180100503@nixpkgs.nixlore.dev>
References: <482329@nixpkgs.nixlore.dev> <482329.rc3180100503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482329#discussion_r3191570431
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

> Oh, you mean it needs a trailing slash?

Yes because of the `alias` (alias takes the location part and replace it exactly with the path given as an argument of alias (https://nginx.org/en/docs/http/ngx_http_core_module.html#alias)), but it also needs to be `/static/` (and NOT `/static/admin`) as we serve all the static endpoints with static files and not only the admin's static files.
