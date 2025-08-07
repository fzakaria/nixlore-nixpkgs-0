From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.langgraph-runtime-inmem: init at 0.6.8
Date: Thu, 07 Aug 2025 13:32:39 +0000
Message-ID: <431562.rc2260355542@nixpkgs.nixlore.dev>
In-Reply-To: <431562.rc2258516341@nixpkgs.nixlore.dev>
References: <431562@nixpkgs.nixlore.dev> <431562.rc2258516341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431562#discussion_r2260355542
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # 1.5.24 (now 1.5.25) only affects non-cpython builds
> +  # upgrade: https://github.com/NixOS/nixpkgs/pull/431547
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "blockbuster>=1.5.24,<2.0.0" \
> +     "blockbuster>=1.5.23,<2.0.0"
> +  '';

Ok, thanks for clarifying. For me, using `pythonRelaxDeps` clearly indicates that "the package has some version constraint that is not satisfied by the version of the dependency in nixpkgs, so we relax it".
In this sense, it already conveys the necessary information.
Nobody really cares what specific version bound is at play. According to me, the `pythonRe{lax,move}Deps` helpers existence is exactly targeting this use-case (i.e. relexing/removing a python dependency).
It is more straightforward and more future-proof.

I cannot point to specific occurrences, but more experienced committers than me have advised me to switch from `substituteInPlace` to `pythonRemoveDeps` for such situations.

Here, I would advise to use the aforementioned helper, and eventually to add a comment if you feel that it's necessary.

Having said all of this, this clearly falls in the grey "subjective appreciation" zone and fundamentally does not make any difference.
