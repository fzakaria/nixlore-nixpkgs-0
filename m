From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Thu, 24 Sep 2026 21:17:14 +0000
Message-ID: <543621.rc4098567755@nixpkgs.nixlore.dev>
In-Reply-To: <543621.rc4076979893@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.rc4076979893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r4098567755
X-GitHub-Login: RossSmyth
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

Good catch
