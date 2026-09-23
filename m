From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: add darwin to badPlatforms
Date: Wed, 23 Sep 2026 14:05:32 +0000
Message-ID: <566202.rc4083325589@nixpkgs.nixlore.dev>
In-Reply-To: <566202.patch.bed6c6735cb6@nixpkgs.nixlore.dev>
References: <566202@nixpkgs.nixlore.dev> <566202.patch.bed6c6735cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566202#discussion_r4083325589
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
> @@ -127,5 +128,8 @@ buildNpmPackage (finalAttrs: {
>        sigmasquadron
>      ];
>      mainProgram = "mullvad-vpn";
> +    # Never built on darwin since first introduction in nixpkgs
> +    # The build is currently hardcoded for linux (pack:linux), so adding darwin support will likely require major changes
> +    broken = stdenv.hostPlatform.isDarwin;

Why not `badPlatforms`? The upstream software should run on Darwin, but our packaging limits it to Linux. This should mean badPlatforms is more appropriate, no?
