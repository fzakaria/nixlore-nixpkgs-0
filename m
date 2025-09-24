From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Wed, 24 Sep 2025 23:36:02 +0000
Message-ID: <445544.rc2377293329@nixpkgs.nixlore.dev>
In-Reply-To: <445544.rc2373678375@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.rc2373678375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2377293329
X-GitHub-Login: ThinkChaos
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

Ok thanks for the explanation.  

Could you copy that into the comment then? Cause it's not obvious ATM from just "to prevent restarts" :p
