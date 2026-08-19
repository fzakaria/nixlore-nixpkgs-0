From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Wed, 19 Aug 2026 03:10:27 +0000
Message-ID: <506184.rc3809760602@nixpkgs.nixlore.dev>
In-Reply-To: <506184.rc3805297340@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev> <506184.rc3805297340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#discussion_r3809760602
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh b/pkgs/development/beam-modules/hooks/beam-copy-source-to-sourceRoot-hook.sh

@adamcstephens I tried that first, but `erlangDeterministicBuilds` is not exposed as an environment variable and the hook has to change both `sourceRoot` and `src` around the `cp`, inside  `postUnpackHooks` and not `postPatchHooks` because [`src` and `sourceRoot` are expected to be set by the `unpackPhase`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-sourceRoot), not the `patchPhase`.
All in all I found it clearer to have a new hook, but if you're ok with exposing a new envvar and using a pair of `if`s I can try to come up with a solution using a single hook.
