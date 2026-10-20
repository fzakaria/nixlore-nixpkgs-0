From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:08:04 +0000
Message-ID: <574069.rc4326596652@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326596652
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +        For global configuration, consider `config.services.fluxer.settings`.
> +      '';
> +      type = types.submodule {
> +        freeformType = settingsType;
> +        config = default; # Put here so we don't accidentally overwrite the entirety of the defaults
> +      };
> +      default = { };
> +    };

This makes NixOS systems with the default docs settings fail to build. Note, not just every system that enables fluxer, but *every system*, because this makes the docs fail to evaluate, since the option type depends on the user's configuration.

Fix by changing the type to `type = types.submodule { freeformType = settingsType; };`.
