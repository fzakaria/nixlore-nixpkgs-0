From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 08:19:32 +0000
Message-ID: <445544.rc2374918590@nixpkgs.nixlore.dev>
In-Reply-To: <445544.rc2373678375@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.rc2373678375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2374918590
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +    # of the nginx.service unit.
> +    // lib.optionalAttrs cfg.enableReload (
> +      lib.listToAttrs (
> +        map (
> +          name:
> +          lib.nameValuePair name {
> +            before = [ "nginx.service" ];
> +            wantedBy = [ "nginx.service" ];

No, we can't, unfortunately. Moving the systemd dependencies to the ACME units is the primary change of this PR. This is required because of how s-t-c works.

- When we're in certificate creation scenario 1 "nginx is not started yet", we need to have this before/after relationship.
- Configuring this relationship in `nginx.service` would lead to s-t-c restarting `nginx.service` when a new certificate is added:  Looking at [s-t-c Line 459](https://github.com/NixOS/nixpkgs/blob/67b8817f26366b93f07be8841ae9001b5af4e246/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L459), it will restart a unit when their direct unit properties, including `After`, `Wants`, changes.
