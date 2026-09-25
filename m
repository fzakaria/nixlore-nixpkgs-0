From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Fri, 25 Sep 2026 23:09:09 +0000
Message-ID: <544993.rc4109294586@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3989154547@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3989154547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4109294586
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

With the last attempts at the commits, the CIs passed for master!

https://github.com/rocq-community/coq-nix-toolbox/actions/runs/36198346307?pr=497

I had to be more careful handling the dev/master versions of both rocqide and rocq-core!

what's interesting in the code of latest commits is the definition of setupSrc
