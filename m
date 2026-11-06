From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Fri, 06 Nov 2026 15:47:22 +0000
Message-ID: <574069.rc4494389102@nixpkgs.nixlore.dev>
In-Reply-To: <574069.rc4326596652@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.rc4326596652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4494389102
X-GitHub-Login: strangeglyph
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

The problem I had was that if I didn't put the overarching settings into the submodule config and instead put it into the defaults, the entire overarching settings got discarded if anything got assigned to the subservice config. I'll have to think about how to merge the overarching settings into the subservice settings in that case...
