From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 05 Aug 2026 13:37:19 +0000
Message-ID: <548689.rc3721017448@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3721017448
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,340 @@
> [...]
> -          type = lib.types.listOf lib.types.str;
> -          default = [ ];
> -          description = ''
> -            List of UIDs of all users for which this application is allowed location
> -            info access, Defaults to an empty string to allow it for all users.
> -          '';
> -        };
> +  ini = pkgs.formats.ini { listToValue = xs: lib.concatStringsSep ";" xs; };

```suggestion
  ini = pkgs.formats.ini { listToValue = lib.concatStringsSep ";"; };
```
