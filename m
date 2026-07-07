From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Tue, 07 Jul 2026 18:52:19 +0000
Message-ID: <526624.rc3538912111@nixpkgs.nixlore.dev>
In-Reply-To: <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev> <526624.patch.d59ff0c996a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#discussion_r3538912111
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,41 @@
> [...]
> +      pkgs.oo7-server
> +      pkgs.oo7-portal
> +      pkgs.oo7-pam
> +    ];
> +
> +    services.dbus.packages = [
> +      pkgs.oo7-server
> +    ];

This package includes systemd units

```suggestion
    services.dbus.packages = [ pkgs.oo7-server ];
    systemd.packages = [ pkgs.oo7-server ];
```
