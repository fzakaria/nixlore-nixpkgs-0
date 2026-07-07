From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moonlight-qt: add module
Date: Tue, 07 Jul 2026 14:47:47 +0000
Message-ID: <537882.rc3537405982@nixpkgs.nixlore.dev>
In-Reply-To: <537882.rc3537265195@nixpkgs.nixlore.dev>
References: <537882@nixpkgs.nixlore.dev> <537882.rc3537265195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537882#discussion_r3537405982
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/moonlight-qt.nix b/nixos/modules/programs/moonlight-qt.nix
> @@ -0,0 +1,39 @@
> [...]
> +    capSysNice = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Add the CAP_SYS_NICE capability to Moonlight Qt so that it may raise
> +        its scheduling priority.
> +      '';
> +    };

It follows the precedent where capability wrapper options are disabled by default, e.g. `programs.gamescope.capSysNice` and `services.sunshine.capSysAdmin`.

Also, it makes sense to me for it to be disabled by default since it grants it an additional Linux security capability, and also isn't critical to Moonlight's function
