From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Sun, 13 Sep 2026 22:54:08 +0000
Message-ID: <544993.rc4001162385@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3989154547@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3989154547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4001162385
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  # Same repository (and release hashes) as rocq-core
> +  # release = { version = "rocq-core src hash for that version"; };
> +  release = {
> +    "${version'}".sha256 = (rocq-core'.src.hash);
> +  };
> +  releaseRev = v: "V${v}";
> +  # NOTE: directly reusing `rocq-core.src` falls into the `case = isString` of
> +  # the mkRocqDerivation fetcher, causing to set the package version as "dev"

Currently I am not fully happy about my solution because of the `master` CI from the `coq-nix-toolbox`.

I am not sure of the way forward since with my solution, I don't think I handle the `dev` package version properly (when `version = "master"` is set for `rocq-core`). I reuse the hashes from `rocq-core` but of course, none is defined for `master` since it is ever changing.

But I have not yet found a more satisfying solution imo...
