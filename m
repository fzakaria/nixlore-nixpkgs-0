From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Wed, 17 Dec 2025 15:18:57 +0000
Message-ID: <468537.rc2627483355@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2617050480@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2617050480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2627483355
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +    unpackPhase = ''
> +      cp ${./libsane-smfp-wrapper.c} libsane-smfp-wrapper.c
> +    '';
> +
> +    postPatch = ''
> +      substitute libsane-smfp-wrapper.c lib.c \
> +        --subst-var-by libsane_smfp_cfg_to "${unpacked}/noarch/libsane-smfp.cfg" \

I've skimmed through the source tree, there seem to be a few approaches, I've tried one — it didn't work, tried another one — everything worked as intended. So I've stuck with it. Take a look, please, it might be not the best one :).
