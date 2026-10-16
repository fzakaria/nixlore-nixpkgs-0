From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle-components.isabelle-linter: bring isabelle-linter in-sync with nixpkgs' isabelle and add tests
Date: Fri, 16 Oct 2026 06:16:37 +0000
Message-ID: <574437.rc4291489000@nixpkgs.nixlore.dev>
In-Reply-To: <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
References: <574437@nixpkgs.nixlore.dev> <574437.patch.99ef60efece5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574437#discussion_r4291489000
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/tests/linter.nix b/pkgs/by-name/is/isabelle/tests/linter.nix
> @@ -0,0 +1,58 @@
> [...]
> +    fi
> +
> +    if [ "$lint_status" -eq 0 ]; then
> +      echo "isabelle lint -f warn reported something but exited with 0" >&2
> +      exit 1
> +    fi
> +
> +    touch $out

Would it be worth copying `lint.log` to `$out`, so there's a record of the test output outside of the logs?
