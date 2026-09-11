From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Fri, 11 Sep 2026 12:35:00 +0000
Message-ID: <544993.rc3989154547@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3989154547
X-GitHub-Login: Zimmi48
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

I also encountered this issue in an intermediate version of #541797, and I had another solution that required modifying the `mkRocqDerivation` fetcher: https://github.com/NixOS/nixpkgs/commit/cd5fe20bfde315709d7ad9461df04beaf289e2e7
But in the end, I dropped this commit because we can just reuse the previous `coq` definition to provide the compat binaries.
