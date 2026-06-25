From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Write all pam.d config in a single derivation
Date: Thu, 25 Jun 2026 14:01:10 +0000
Message-ID: <525102.rc3474976354@nixpkgs.nixlore.dev>
In-Reply-To: <525102.patch.f072535eb284@nixpkgs.nixlore.dev>
References: <525102@nixpkgs.nixlore.dev> <525102.patch.f072535eb284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525102#discussion_r3474976354
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2562,7 +2553,26 @@ in
> [...]
> +            {
> +              __structuredAttrs = true;
> +              services = lib.mapAttrs (_: svc: svc.text) enabledServices;
> +            }
> +            ''
> +              mkdir $out
> +              for i in "''${!services[@]}"; do
> +                echo "''${services[$i]}" > "$out/$i"

To remove trailing \n
```suggestion
                printf '%s' "${services[$i]}" > "$out/$i"
```
