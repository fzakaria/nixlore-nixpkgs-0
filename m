From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: move license check "behind" meta.unfree eval
Date: Sat, 19 Jul 2025 20:48:47 +0000
Message-ID: <426642.rc2217452764@nixpkgs.nixlore.dev>
In-Reply-To: <426642.patch.ccd127bc7ce5@nixpkgs.nixlore.dev>
References: <426642@nixpkgs.nixlore.dev> <426642.patch.ccd127bc7ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426642#discussion_r2217452764
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/sc2-headless/maps.nix b/pkgs/applications/science/machine-learning/sc2-headless/maps.nix
> @@ -1,12 +1,21 @@
> [...]
> -    (fetchzip args).overrideAttrs (old: {
> -      UNZIP = "-j -P iagreetotheeula";
> -    });
> +    if !licenseAccepted then
> +      throw ''
> +        You must accept the Blizzard® Starcraft® II AI and Machine Learning License at
> +        https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html
> +        by setting nixpkgs config option 'sc2-headless.accept_license = true;'

We really need to re-do https://github.com/NixOS/nixpkgs/pull/330753. (Tracking issue: https://github.com/NixOS/nixpkgs/issues/330627)
