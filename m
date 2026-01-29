From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Thu, 29 Jan 2026 07:45:47 +0000
Message-ID: <458083.rc2740361948@nixpkgs.nixlore.dev>
In-Reply-To: <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.patch.f184341c7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2740361948
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,237 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      wrapGAppsHook3
> +    alsa-lib.dev
> +    jack2.dev
> +    libpulseaudio.dev
> +    suil
> +    qt5.qtbase.dev

Why did you use the `.dev` outputs here? I think it should work without them.
