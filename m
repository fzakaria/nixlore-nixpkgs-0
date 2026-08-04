From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 04 Aug 2026 18:40:06 +0000
Message-ID: <442904.rc3715240119@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3715240119
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,925 @@
> [...]
> +        Extra command-line arguments to pass to portmaster-core.
> +        Do not include secrets because these arguments are visible in the
> +        generated systemd unit and process list.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable (mkMerge [

I don't think the mkMerge is needed anymore? This just looks like two plain attrsets.
