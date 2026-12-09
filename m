From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/steve: init
Date: Wed, 09 Dec 2026 23:17:10 +0000
Message-ID: <594632.rc4865135301@nixpkgs.nixlore.dev>
In-Reply-To: <594632.rc4864893411@nixpkgs.nixlore.dev>
References: <594632@nixpkgs.nixlore.dev> <594632.rc4864893411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594632#discussion_r4865135301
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

Sorry for that, will try to unblock this reasonably fast. I also want to get steve in the tree so that I can start also sending patches to steve ^^, thank you for testing!
