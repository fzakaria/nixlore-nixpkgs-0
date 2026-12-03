From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 21:27:55 +0000
Message-ID: <591060.rc4791762935@nixpkgs.nixlore.dev>
In-Reply-To: <591060.rc4786336766@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.rc4786336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4791762935
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +    for m in $(cat "$NIX_BUILD_TOP/base-order.txt"); do
> +      p=$(echo "$m" | tr . /); log="../../logs/$m.log"
> +      if [ -f "$p.lhs" ]; then src="$p.lhs"; else src="$p.hs"; fi
> +      export TMPDIR="$NIX_BUILD_TOP/tmp/$m"; mkdir -p "$TMPDIR"
> +      rc=0; compile || rc=$?; note=
> +      if grep -qE 'ERR: stack overflow|ERR: heap exhausted|stack overflow: use \+RTS' "$log"; then
> +        rc=0; compile -fno-strictness || rc=$?; note=" [-fno-strictness]"
> +      fi

It isn't a bug in either GHC or MicroHs.  Stage 1 is GHC 6.2.2 running on the MicroHs runtime, which does no strictness analysis, so on a few modules GHC's demand analyser builds up chains of thunks until MicroHs runs out of stack or heap.  When GHC compiled itself, its own strictness analysis kept those chains short.  With `-fno-strictness` those modules compile in seconds ([D47](https://github.com/andreabedini/ghc-bootstrap/blob/436cc10129a2119a9de1389bcdbdae02fb7ed7fb/DECISIONS.md#d47--the-compiler-links-runs-and-compiles-base-137143-modules-to-hc)).

It matches on the messages because running out of stack or heap exits with status 1, like a compile error.  I've added comments for both.  The native stages compile every module at plain `-O`, and the installed compiler's base comes from 6.2.2's own build system, not from this derivation.
