From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Wed, 04 Mar 2026 01:48:55 +0000
Message-ID: <483360.rc2881373007@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2881373007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,87 @@
> [...]
> +    environment = {
> +      systemPackages = [ cfg.package ] ++ cfg.schedsPackages;
> +      etc = lib.mkIf (cfg.settings != { }) {
> +        "scx_loader.toml".source = settingsFormat.generate "scx_loader.toml" cfg.settings;
> +      };
> +    };
> +
> +    assertions = [

We normally write assertions and warnings first after config
