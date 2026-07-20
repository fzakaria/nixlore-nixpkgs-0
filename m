From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Mon, 20 Jul 2026 13:04:23 +0000
Message-ID: <543621.rc3614467746@nixpkgs.nixlore.dev>
In-Reply-To: <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.patch.31d40a5345d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3614467746
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -146,6 +163,36 @@ in
> [...]
> +        __structuredAttrs = true;
> +
> +        nativeBuildInputs = [
> +          makeBinaryWrapper
> +        ];
> +
> +        postBuild = ''
> +          makeWrapper "${lib.getExe cfg.finalPackage}" "$out/bin/navidrome-service" \

We should document how to use this, also I wonder if we should call it `navidrome-cli`? Service here makes me think it's the systemd service. Just a suggestion open to other ideas.
