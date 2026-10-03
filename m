From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicle: use `cfg.package` to check config
Date: Sat, 03 Oct 2026 17:32:52 +0000
Message-ID: <569876.rc4174141782@nixpkgs.nixlore.dev>
In-Reply-To: <569876.patch.98880fa6661d@nixpkgs.nixlore.dev>
References: <569876@nixpkgs.nixlore.dev> <569876.patch.98880fa6661d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569876#discussion_r4174141782
X-GitHub-Login: ju1m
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

FWIW, I used `pkgs.buildPackages.radicle-node` to check the configuration at build time because that's what many other modules do (`sshd`, `logrotate`, `sudo`, …) to check their configuration at build time.
I guess it's important when cross-compiling to ensure that the build machine can run `radicle-node` even when `cfg.package` targets a different architecture.
