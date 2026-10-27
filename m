From: "Joey574" <Joey574@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciipat: init at 1.7.0
Date: Tue, 27 Oct 2026 18:43:48 +0000
Message-ID: <578155.rc4392751105@nixpkgs.nixlore.dev>
In-Reply-To: <578155.rc4391600469@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev> <578155.rc4391600469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155#discussion_r4392751105
X-GitHub-Login: Joey574
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  libxi,
> +  libpulseaudio,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "asciipat";
> +  version = "1.7";

The build fails without cmake at this version, with 
```
> Running phase: installPhase
> install flags: SHELL=/nix/store/jnyfsf2mp08d1xyz2m72ic2vz2kcx0sd-bash-5.3p9/bin/bash install
> make: *** No rule to make target 'install'.  Stop.
```

I'm unsure if it would be preferred to keep cmake at the current tagged version or to pin it to the commit that adds cmake.
