From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/fw-fanctrl: avoid IFD
Date: Mon, 20 Apr 2026 07:28:36 +0000
Message-ID: <511425.c4278654343@nixpkgs.nixlore.dev>
In-Reply-To: <511425@nixpkgs.nixlore.dev>
References: <511425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511425#issuecomment-4278654343
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is `runCommand` better then the current `configFormat.generate`?

The problem is the call to `builtins.readFile` in this line: https://github.com/NixOS/nixpkgs/blob/a8ad92a6d7a95e530d0d07c062dbddb6d21487de/nixos/modules/hardware/fw-fanctrl.nix#L100

This is an example of Import From Derivation (IFD). [This page](https://nix.dev/manual/nix/2.31/language/import-from-derivation) has a good explanation of why this is bad for performance:
> This has performance implications: Evaluation can only finish when all required store objects are realised. Since the Nix language evaluator is sequential, it only finds store paths to read from one at a time. While realisation is always parallel, in this case it cannot be done for all required store paths at once, and is therefore much slower than otherwise.

(In fact, Nixpkgs [dissallows IFD](https://github.com/NixOS/nixpkgs/blob/a8ad92a6d7a95e530d0d07c062dbddb6d21487de/pkgs/README.md#import-from-derivation) during package builds.)

The idea is that, during evaluation, when Nix gets to the point of trying to figure out the value of `defaultConfig` (to pass it into `lib.attrsets.recursiveUpdate` in the next line), it runs into the problem of having to read from a file which may not be in the Nix store. So evaluation stops while `cfg.package` either gets built or pulled from a binary cache.

> Is `runCommand` executet at build time, and if yes, why is this better than at eval?

Making `finalConfig` the output of a `runCommand` like this means that Nix does not have to stop evaluating and do any builds to figure out the value of any option (!). At eval time it only needs to figure out the filename of `finalConfig`, and that depends only on the `runCommand` derivation's `.drv`.

Nix then builds/downloads `cfg.package` after eval is finished, in parallel with all the other derivations that end up forming the NixOS configuration.
