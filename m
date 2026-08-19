From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Wed, 19 Aug 2026 14:15:13 +0000
Message-ID: <506184.rc3813772866@nixpkgs.nixlore.dev>
In-Reply-To: <506184.rc3805302684@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev> <506184.rc3805302684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#discussion_r3813772866
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh b/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh

No, I don't think we should support it at all. This seems to be self-inflicted, and I don't want to add a workaround for such. Whatever this [bonfire-setup](https://github.com/adamcstephens/nixpkgs/blob/a63a348ed37d39e13bd7d467335d2cb21a0a34fd/pkgs/by-name/bo/bonfire/generic.nix#L344) is doing, it's building a bunch of stuff into the config directory and surface_form_helper is then [apparently compiling within that config directory](https://github.com/surface-ui/surface/blob/b378f199a265e86afdf6efbc66dd174b6e002d89/lib/mix/tasks/compile/surface.asset_generator.ex#L186). It's not completely clear to me why its cwd is `config/`, but we don't need a global change to accommodate this.

This can be handled at the problem point, though I'd argue this is a workaround for some other root cause and not a proper fix.

```
surface_form_helpers = previousMixPkgs.surface_form_helpers.overrideAttrs (previousMixPkg: {
  postPatch = ''
    rm config
    cp --no-preserve=mode -r "$appConfigPath" config
  '';
});
```
