From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Tue, 12 May 2026 00:39:44 +0000
Message-ID: <518405.rc3222981658@nixpkgs.nixlore.dev>
In-Reply-To: <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev> <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3222981658
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iortcw_sp/package.nix b/pkgs/by-name/io/iortcw_sp/package.nix
> @@ -4,30 +4,38 @@
> [...]
>    # Constexpr is a reserved keyword since C++11 that can't be overwritten. Replacing constexpr with
>    # const_expr is necessary in this case for the build to function.
>    postPatch = ''
>      substituteInPlace code/tools/lcc/src/{c.h,init.c,simp.c,stmt.c} \
>        --replace-fail 'constexpr' 'const_expr'
> +    substituteInPlace Makefile \
> +      --replace-fail "gcc" "cc"
> +  ''

`substituteInPlace Makefile --replace-fail "gcc" "cc"` will replace every occurrence of the substring `gcc` in the Makefile, which is brittle and can unintentionally rewrite unrelated tokens (e.g. tool names like `gcc-ar` or comments/paths). Prefer setting `CC` via `makeFlags`/environment or replacing only the specific assignment/invocation that hard-codes gcc.
