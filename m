From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicle: use `cfg.package` to check config
Date: Sun, 04 Oct 2026 08:01:12 +0000
Message-ID: <569876.rc4176663235@nixpkgs.nixlore.dev>
In-Reply-To: <569876.rc4174141782@nixpkgs.nixlore.dev>
References: <569876@nixpkgs.nixlore.dev> <569876.rc4174141782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569876#discussion_r4176663235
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

@Defelo 

### On cross-compiling
I do cross compile from my `x86_64-linux` laptop to my `armv7l-linux` single-board computer (`Cubieboard2`) whose CPU/RAM are so slow/low that compiling natively takes ages.
It worked well last time I checked with just:
```
nixpkgs.buildPlatform = {
  system = "x86_64-linux";
  config = "x86_64-unknown-linux-gnu";
};
nixpkgs.hostPlatform = {
  system = "armv7l-linux";
  config = "armv7l-unknown-linux-gnueabihf";
};
```
Obviously, I'm cross-compiling only the bare minimum tools, the kernel being the most resource intensive even after disabling plenty of kernel modules.
And I must add that I was recently told that cross-compiling is not as great as native compiling to catch bugs, especially hardware bugs, so native compiling should likely be preferred when one has the choice.

### On reusing `cfg.package` only when `buildPlatform.canExecute pkgs.stdenv.hostPlatform`
But, I do understand the mismatch problem you raise, and short of using an overlay that would change the underlying `version`, affecting both `pkgs.radicle-node` and `pkgs.buildPackages.radicle-node`, or introducing a new option, here is what's done in `sshd` or `man-db`:
https://github.com/NixOS/nixpkgs/blob/a322c65bf7233456788a9ebf03bc067db7dc090a/nixos/modules/misc/man-db.nix#L73-L82
Maybe that strikes a middle ground that is not too confusing.
In any case I let you decide.
Cheers.
