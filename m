From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidndkPkgs_29: init at 29.0.14206865 (plus androidenv autoupdate)
Date: Wed, 08 Oct 2025 21:12:32 +0000
Message-ID: <450068.rc2415048628@nixpkgs.nixlore.dev>
In-Reply-To: <450068.patch.f4e08271a62d@nixpkgs.nixlore.dev>
References: <450068@nixpkgs.nixlore.dev> <450068.patch.f4e08271a62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450068#discussion_r2415048628
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -110,7 +110,7 @@ in
>              1
>            else
>              coerceInt (parseVersion repo "platforms" minPlatformVersion);
> -        latestPlatformVersionInt = lib.max minPlatformVersionInt (coerceInt repo.latest.platforms);
> +        latestPlatformVersionInt = lib.max minPlatformVersionInt (coerceInt (lib.versions.major repo.latest.platforms));

I'm not 100% on this fix, but without it eval failed with `error: toIntBase10: Could not convert "36.1" to int.`
