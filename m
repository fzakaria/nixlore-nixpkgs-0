From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/steve: init
Date: Wed, 09 Dec 2026 22:52:42 +0000
Message-ID: <594632.rc4864893411@nixpkgs.nixlore.dev>
In-Reply-To: <594632.patch.af65e81bd8b5@nixpkgs.nixlore.dev>
References: <594632@nixpkgs.nixlore.dev> <594632.patch.af65e81bd8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594632#discussion_r4864893411
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209225242.5aDLgJD3bqNxloYNo3RNMeUM8i4LTh5Aewh-MuUkFqw@z>

> diff --git a/nixos/modules/services/system/steve.nix b/nixos/modules/services/system/steve.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +      (lib.mkIf cfg.enableAutomaticSandboxPathSetup {
> +        nix.settings.sandbox-paths = [ cfg.device ];
> +      })
> +
> +      (lib.mkIf cfg.enableAutomaticJobserverAdvertisement {
> +        # As soon as this gets passed, `stdenv/setup.sh` and co. will stop passing -j, see `inJobserver` function.
> +        nix.envVars.MAKEFLAGS = lib.mkDefault "--jobserver-auth=fifo:${cfg.device}";

perhaps a bit of a silly question, we might be misunderstanding, but uh, how does this work? we wanted to use this to test your other stdenv pr, but the derivations aren't picking up on the existence of the jobserver. the line below works fine in the ambient user environment, including control with `stevie`, but we don't quite see how this line would make the env var available to nix builds. this `MAKEFLAGS` value ends up in the nix daemon's systemd service, but aren't those environment variables stripped before it's made available to the nix sandbox?

(it's also possible this is something about our wacky experimental lix setup; we're currently using 2.97.0-dev-c958d3c with auto-allocate-uids, cgroups, experimental rpc, and maybe other things. but even `NIX_REMOTE="" nom-build --option auto-allocate-uids false --no-use-cgroups -A some-attr` seems not to be working so…. if this does work for you, let us know, and we'll try to figure out what knobs to turn, but at present, we don't see how this should work even in principle.)
