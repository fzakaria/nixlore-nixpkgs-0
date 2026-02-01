From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Sun, 01 Feb 2026 15:12:20 +0000
Message-ID: <458083.rc2751353219@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2746112511@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2746112511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2751353219
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,234 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      wrapGAppsHook3
> +    alsa-lib
> +    jack2
> +    libpulseaudio
> +    suil
> +    qt5.qtbase

> > More out of curiosity, how did you figure out from this error that qt5.qtbase is needed here?
> 
> I removed qtbase from buildinputs and I saw the error.

@mio-19 I was talking this whole time about the presence of `qtbase` in `nativeBuildInputs`.
