From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicle: use `cfg.package` to check config
Date: Sat, 03 Oct 2026 18:05:57 +0000
Message-ID: <569876.rc4174249197@nixpkgs.nixlore.dev>
In-Reply-To: <569876.rc4174141782@nixpkgs.nixlore.dev>
References: <569876@nixpkgs.nixlore.dev> <569876.rc4174141782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569876#discussion_r4174249197
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -208,7 +203,7 @@ in
>                ln -s $out config.json
>                install -D -m 644 /dev/stdin keys/radicle.pub <<<"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBgFMhajUng+Rjj/sCFXI9PzG8BQjru2n7JgUVF1Kbv5 snakeoil"
>                export RAD_HOME=$PWD
> -              ${lib.getExe' pkgs.buildPackages.radicle-node "rad"} config >/dev/null || {
> +              ${lib.getExe' cfg.package "rad"} config >/dev/null || {

That's true, but in my experience it's unrealistic to cross-compile an entire nixos system (at least for me this never worked). But overriding a package for a module is fairly common (which is why we have this option in the first place), and as a user I would expect the package I set here to be used everywhere in this module. Also, the default package and the override might disagree on whether the config file is valid when using a different radicle version, so I don't think we should use different packages for checking the config and running the service. 

If someone is actually cross-compiling their nixos config, I guess we could just add a separate package option which is then only used at build time, so please let me know if that's the case.
