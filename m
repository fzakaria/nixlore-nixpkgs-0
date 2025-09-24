From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 08:51:20 +0000
Message-ID: <445544.rc2375049945@nixpkgs.nixlore.dev>
In-Reply-To: <445544.rc2373629565@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.rc2373629565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2375049945
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +          name:
> +          lib.nameValuePair name {
> +            before = [ "nginx.service" ];
> +            wantedBy = [ "nginx.service" ];
> +          }
> +        ) (builtins.map (name: "acme-${name}") vhostCertNames)
> +      )
> +    );

I personally, see more `map` uses, I like this more. I changed the inline name formatting
