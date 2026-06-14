From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Sun, 14 Jun 2026 17:01:32 +0000
Message-ID: <529621.rc3409907678@nixpkgs.nixlore.dev>
In-Reply-To: <529621.rc3408741591@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.rc3408741591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3409907678
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,466 @@
> [...]
> +  hasPodman = config.virtualisation.podman.enable;
> +  hasContainerRuntime = hasDocker || hasPodman;
> +  labels =
> +    instance:
> +    instance.settings.runner.labels
> +    ++ (lib.flatten (
> +      lib.mapAttrsToList (_: value: value.labels or [ ]) instance.settings.server.connections
> +    ));

I am sorry ~~Dave~~ hexa, I am afraid I can't do that.

I looked at a bunch of lib functions again but came back empty-handed. I mean sure, I could rewrite this as a `lib.foldr`, but I don't think that would make this easier to follow.

Adam came up with the following. Perhaps you prefer his version?
https://github.com/NixOS/nixpkgs/pull/496325/changes#diff-e6cd9d8453d0e3b230ed171ddae369068e84fc862d636e14fd46cc349eb0e11aR37-R42
