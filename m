From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/steve: init
Date: Wed, 09 Dec 2026 23:09:52 +0000
Message-ID: <594632.rc4865065249@nixpkgs.nixlore.dev>
In-Reply-To: <594632.rc4864893411@nixpkgs.nixlore.dev>
References: <594632@nixpkgs.nixlore.dev> <594632.rc4864893411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594632#discussion_r4865065249
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

As I split the PRs, it's entirely possible I fucked up something during my various rebases, but the NixOS test was the "proof witness" that the thing worked out.

The staging change is not fully ready on my side, I'm not satisfied with a couple of things, I will move this PR to draft until I finish making these things ready.
