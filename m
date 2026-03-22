From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Sun, 22 Mar 2026 12:44:54 +0000
Message-ID: <501959.rc2971483130@nixpkgs.nixlore.dev>
In-Reply-To: <501959.rc2970012225@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev> <501959.rc2970012225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#discussion_r2971483130
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -76,25 +76,26 @@ let
> [...]
>    confFile = pkgs.writeTextFile {
>      name = "named.conf";
>      checkPhase = ''
> -      runHook preCheck
> -      echo "Checking named configuration file...";
> -      ${lib.getExe' bindPkg "named-checkconf"} -z $target -t ${cfg.directory}
> -      runHook postCheck
> +      ${lib.optionalString cfg.checkConfig ''

That is a valid concern.

From what I understand, [ `writeTextFile` uses `runCommand`](https://github.com/NixOS/nixpkgs/blob/5150456e7f59a515b80c5ddca4f96176e3b5a95d/pkgs/build-support/trivial-builders/default.nix#L125) which in turn [uses of the `buildCommand` attribute](https://github.com/NixOS/nixpkgs/blob/5150456e7f59a515b80c5ddca4f96176e3b5a95d/pkgs/build-support/trivial-builders/default.nix#L80) of `mkDerivation`. `buildCommand` [bypasses the phases](https://github.com/NixOS/nixpkgs/blob/5150456e7f59a515b80c5ddca4f96176e3b5a95d/pkgs/stdenv/generic/setup.sh#L1801-L1804) of `mkDerivation`.


The `checkPhase` attribute of `writeTextFile` is actually [a simple `eval` added at the end of the `buildCommand`](https://github.com/NixOS/nixpkgs/blob/5150456e7f59a515b80c5ddca4f96176e3b5a95d/pkgs/build-support/trivial-builders/default.nix#L165).

[The writer `writeShellApplication` adds the `runHook` hooks](https://github.com/NixOS/nixpkgs/blob/5150456e7f59a515b80c5ddca4f96176e3b5a95d/pkgs/build-support/trivial-builders/default.nix#L319-L322) but [some other writers](https://github.com/NixOS/nixpkgs/blob/5150456e7f59a515b80c5ddca4f96176e3b5a95d/pkgs/build-support/trivial-builders/default.nix#L222) [do not](https://github.com/NixOS/nixpkgs/blob/5150456e7f59a515b80c5ddca4f96176e3b5a95d/pkgs/build-support/trivial-builders/default.nix#L239).

So phases and hooks seem to be mostly unsupported in trivial builders / writers.

Finally, I am not sure that a user could even override this `confFile` derivation (eg. to add a `pre` hook) since we don't expose the derivation to the users. What would be the use case is also unclear to me!

So if you do not have any objection, IMO, it's not worth supporting these hooks.
