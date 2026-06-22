From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 12:31:51 +0000
Message-ID: <533439.rc3452199387@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3452199387
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -137,10 +137,18 @@ let
> [...]
> -      ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" "$wrapperDir/${program}"
> +      ${lib.optionalString (!config.boot.isNspawnContainer) ''
> +        # Set desired capabilities on the file plus cap_setpcap so
> +        # the wrapper program can elevate the capabilities set on
> +        # its file into the Ambient set.
> +        ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" "$wrapperDir/${program}"
> +      ''}
> +      # Inside a systemd-nspawn test container the build sandbox's user namespace

```suggestion
      # Inside a systemd-nspawn container the build sandbox's user namespace
```

Theoretically this is not limited to tests, but to any case where there is an nspawn container running in the sandbox.
