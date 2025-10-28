From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {libtransmission_3,transmission_3{,-gtk,-qt,_noSystemd},torrential}: drop
Date: Tue, 28 Oct 2025 20:29:38 +0000
Message-ID: <456060.rc2470950361@nixpkgs.nixlore.dev>
In-Reply-To: <456060.patch.0c3f4b7d67c6@nixpkgs.nixlore.dev>
References: <456060@nixpkgs.nixlore.dev> <456060.patch.0c3f4b7d67c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456060#discussion_r2470950361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -222,10 +219,19 @@ in
> [...]
> +        }
> +        // {
> +          defaultText = ''
> +            if lib.versionAtLeast config.system.stateVersion "25.11" then
> +              pkgs.transmission_4
> +            else
> +              «error message»
> +          '';

I'm not sure we need this additional `defaultText`, I'd just stick with the default.
