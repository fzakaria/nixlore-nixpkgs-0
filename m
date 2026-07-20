From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Mon, 20 Jul 2026 13:44:30 +0000
Message-ID: <543621.rc3614729989@nixpkgs.nixlore.dev>
In-Reply-To: <543621.rc3614440856@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.rc3614440856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3614729989
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -34,6 +39,18 @@ in
> [...]
> +        type = bool;
> +        default = true;
> +        example = false;
> +        description = ''
> +          Add a wrapped Navidrome to PATH for CLI admin tasks.
> +          This wrapped Navidrome will be called "navidrome-service".
> +
> +          NOTE: This will not have the EnvironmentFile applied.

I would have the expectation that an invocation of the navidrome admin cli would need to be run with sudo or as the navidrome user itself, do you think we should allow non-privileged use?
