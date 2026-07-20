From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Mon, 20 Jul 2026 13:39:17 +0000
Message-ID: <543621.rc3614695558@nixpkgs.nixlore.dev>
In-Reply-To: <543621.rc3614467746@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev> <543621.rc3614467746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#discussion_r3614695558
X-GitHub-Login: RossSmyth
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

Yeah that sounds fine, I mainly just want to make it clear that it's a specific navidrome instance and not just the raw navidrome executable
