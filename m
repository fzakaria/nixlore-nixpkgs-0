From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Tue, 04 Aug 2026 20:50:14 +0000
Message-ID: <548689.rc3716080928@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3716080928
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,339 @@
> [...]
> +      '')
> +      (mkRemovedOptionModule [ "services" "geoclue2" "staticAltitude" ] ''
> +        Use `services.geoclue2.settings.staticLocation.altitude' instead.
> +      '')
> +      (mkRemovedOptionModule [ "services" "geoclue2" "staticAccuracy" ] ''
> +        Use `services.geoclue2.settings.staticLocation.accuracy' instead.
> +      '')
> +    ];

I think we should use `mkRenamedOptionModule` instead.
