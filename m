From: "GregTaoo" <GregTaoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clashtui: add module and test
Date: Wed, 01 Jul 2026 13:11:34 +0000
Message-ID: <527656.rc3506167948@nixpkgs.nixlore.dev>
In-Reply-To: <527656.rc3505913233@nixpkgs.nixlore.dev>
References: <527656@nixpkgs.nixlore.dev> <527656.rc3505913233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527656#discussion_r3506167948
X-GitHub-Login: GregTaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/clashtui.nix b/nixos/modules/services/networking/clashtui.nix
> @@ -0,0 +1,307 @@
> [...]
> +        extraGroups =
> +          lib.optional cfg.enableMihomo cfg.mihomoGroup ++ lib.optional cfg.enableSingbox cfg.singboxGroup;
> +      }))
> +    ];
> +
> +    # clashtui records core binary paths under stateDir. Point those paths back
> +    # to the NixOS packages instead of copying binaries into mutable storage.
> +    systemd.tmpfiles.rules = [

Thank you. I have changed it to `systemd.tmpfiles.settings` now.
