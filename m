From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Wed, 04 Mar 2026 01:48:34 +0000
Message-ID: <483360.rc2881372267@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2881372267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,87 @@
> [...]
> +    enable = lib.mkEnableOption ''
> +      Whether to enable SCX Loader service, a daemon to run schedulers from userspace using dbus.
> +
> +      ::: {.note}
> +      This service requires a kernel with the Sched-ext feature.
> +      Generally, kernel version 6.12 and later are supported.
> +      :::
> +    '';

```suggestion
    enable = lib.mkEnableOption "" // {
      description = ''
        Whether to enable SCX Loader service, a daemon to run schedulers from userspace using dbus.

	      ::: {.note}
	      This service requires a kernel with the Sched-ext feature.
	      Generally, kernel version 6.12 and later are supported.
	      :::
	    '';
	  };
```
Otherwise we get a prepended Whether to and an extra dot at the end.
