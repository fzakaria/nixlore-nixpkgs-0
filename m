From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add RFC42 settings
Date: Fri, 19 Jun 2026 16:07:32 +0000
Message-ID: <532954.rc3443551276@nixpkgs.nixlore.dev>
In-Reply-To: <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
References: <532954@nixpkgs.nixlore.dev> <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532954#discussion_r3443551276
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -83,94 +91,105 @@ in
> [...]
> +      users.groups.polkituser = { };
> +    }
> +    (lib.mkIf (cfg.expirationSeconds != null) {
> +      environment.etc."polkit-1/polkitd.conf".source = (pkgs.formats.ini { }).generate "polkitd.conf" {
> +        Polkitd.ExpirationSeconds = cfg.persistentAuth.expirationSeconds;
> +      }; # See: man polkitd.conf
> +    })
> +  ]);

Uhh - i would *much* prefer just introducing a proper rfc 42 config here. Maybe with `ExpirationSeconds` being exposed as a dedicated option if you want it searchable on search.nixos.org, but rfc 42 nonetheless.
As yes, i expect we can also just write a basically empty `polkitd.conf`.
