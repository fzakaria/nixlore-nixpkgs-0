From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_8: init at 1.8.0
Date: Wed, 12 Nov 2025 17:17:44 +0000
Message-ID: <459785.rc2519160853@nixpkgs.nixlore.dev>
In-Reply-To: <459785.patch.5bd87c113f2c@nixpkgs.nixlore.dev>
References: <459785@nixpkgs.nixlore.dev> <459785.patch.5bd87c113f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459785#discussion_r2519160853
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9205,19 +9205,35 @@ with pkgs;
> [...]
> -  };
> -  kanidm_1_6 = callPackage ../servers/kanidm/1_6.nix {
> -    kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_6;
> -  };
> -  kanidm_1_7 = callPackage ../servers/kanidm/1_7.nix {
> -    kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_7;
> -  };
> +  inherit

Yes, I hate this too, but this is aligned with the recommended way. Technically the provisioning attributes don't need to be inside this inherit but doing so keeps them together.
