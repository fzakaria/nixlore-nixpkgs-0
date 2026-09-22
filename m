From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Tue, 22 Sep 2026 22:02:50 +0000
Message-ID: <543621.rc4076979893@nixpkgs.nixlore.dev>
In-Reply-To: <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r4076979893
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -146,6 +152,25 @@ in
> [...]
> +
> +      settingsFile = settingsFormat.generate "navidrome.json" cfg.settings;
> +
> +      # Wrapper so that users can do admin tasks with the configured navidrome
> +      wrappedNavi = writeShellScriptBin "navidrome-cli" ''
> +        exec systemd-run \
> +          --quiet \
> +          --ptr \

is this `--pty`?
