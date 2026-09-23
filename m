From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: add darwin to badPlatforms
Date: Wed, 23 Sep 2026 14:16:26 +0000
Message-ID: <566202.rc4083436512@nixpkgs.nixlore.dev>
In-Reply-To: <566202.rc4083325589@nixpkgs.nixlore.dev>
References: <566202@nixpkgs.nixlore.dev> <566202.rc4083325589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566202#discussion_r4083436512
X-GitHub-Login: iedame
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

Makes sense for this case, done! Thank you!
