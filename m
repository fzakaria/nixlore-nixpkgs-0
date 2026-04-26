From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: improve webroot handling
Date: Sun, 26 Apr 2026 14:34:44 +0000
Message-ID: <510615.rc3143632553@nixpkgs.nixlore.dev>
In-Reply-To: <510615.rc3141880122@nixpkgs.nixlore.dev>
References: <510615@nixpkgs.nixlore.dev> <510615.rc3141880122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510615#discussion_r3143632553
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1281,6 +1269,21 @@ in
> [...]
> +            dir
> +            (dir + "/.well-known")
> +            (dir + "/.well-known/acme-challenge")
> +          ]) webroots)
> +          (dir: {
> +            "d" = {
> +              inherit user;
> +              group = "acme";

My point is that the cert's group shouldn't be involved in the webroot logic at all.
