From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Sat, 18 Jul 2026 22:03:07 +0000
Message-ID: <506184.c5013095675@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-5013095675
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens I'm currently packaging Bonfire in NGIpkgs here: https://github.com/ngi-nix/ngipkgs/pull/2155
See `profiles/pkgs/development/beam-modules/build-mix/mix-app-config-patch-hook.sh` to uncomment `cp` and comment `ln`:
```diff
    #cp --no-preserve=mode -r "${appConfigPath}" config
    ln -sf "${appConfigPath}" config
```
~But do no expect it to work besides `bonfire.ember.mixNixDeps.surface_form_helpers`, I'm still struggling to make `mixNixDeps.exla` and `mixNixDeps.evision` updates work~.
NGIpkgs has been archived, hence this PR to prepare a possible migration of Bonfire to Nixpkgs.
