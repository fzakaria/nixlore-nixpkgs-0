From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicle: use `cfg.package` to check config
Date: Sun, 04 Oct 2026 14:49:04 +0000
Message-ID: <569876.rc4178128241@nixpkgs.nixlore.dev>
In-Reply-To: <569876.rc4174141782@nixpkgs.nixlore.dev>
References: <569876@nixpkgs.nixlore.dev> <569876.rc4174141782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569876#discussion_r4178128241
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

> I do cross compile from my `x86_64-linux` laptop to my `armv7l-linux` single-board computer (`Cubieboard2`) whose CPU/RAM are so slow/low that compiling natively takes ages.

Ah, that's good to know. For my rpi3 I just emulate the build on my `x86_64-linux` machine (using `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`), but I don't know whether this would work in your case.

> But, I do understand the mismatch problem you raise, and short of using an overlay that would change the underlying `version`, affecting both `pkgs.radicle-node` and `pkgs.buildPackages.radicle-node`, or introducing a new option, here is what's done in `sshd` or `man-db`:
> 
> https://github.com/NixOS/nixpkgs/blob/a322c65bf7233456788a9ebf03bc067db7dc090a/nixos/modules/misc/man-db.nix#L73-L82
> 
> Maybe that strikes a middle ground that is not too confusing.
> In any case I let you decide.

Sure, that works for me. I've updated the PR. Thank you!
