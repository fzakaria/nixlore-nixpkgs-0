From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 21 Sep 2026 12:55:13 +0000
Message-ID: <544993.rc4062291871@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3989154547@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3989154547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4062291871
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

Thanks for raising this issue. It is worrying indeed, if this breaks the generation of the CI files of the Coq Nix Toolbox.

@proux01 or @CohenCyril might be able to help?
