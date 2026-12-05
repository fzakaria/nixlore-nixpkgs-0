From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 05 Dec 2026 15:09:45 +0000
Message-ID: <591060.rc4811599179@nixpkgs.nixlore.dev>
In-Reply-To: <591060.rc4786336766@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.rc4786336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4811599179
X-GitHub-Login: Pandapip1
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

On further reflection: I think a blanket `-fno-strictness` with a similar comment is probably better here than what you currently have since it keeps the bootstrap smaller and therefore easier to review.
