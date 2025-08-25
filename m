From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Mon, 25 Aug 2025 18:08:54 +0000
Message-ID: <434501.rc2298771445@nixpkgs.nixlore.dev>
In-Reply-To: <434501.patch.10795162f869@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.patch.10795162f869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2298771445
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
> @@ -24,102 +24,109 @@ let
> [...]
> +    broken = stdenvNoCC.hostPlatform.isAarch32;
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    teams = [ lib.teams.windows ];
> +    platforms = lib.platforms.all;
> +    # The arm manifest is missing critical pieces.
> +    broken = stdenvNoCC.hostPlatform.isAarch;
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    teams = [ lib.teams.windows ];

Rebase went wrong a bit here in the second commit.
