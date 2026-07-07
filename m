From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Tue, 07 Jul 2026 16:36:09 +0000
Message-ID: <518405.rc3538135818@nixpkgs.nixlore.dev>
In-Reply-To: <518405.rc3222981658@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev> <518405.rc3222981658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3538135818
X-GitHub-Login: ShamrockLee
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

I second this. Please set `buildFlags` instead.

```nix
{
  buildFlags = [
    "CC=cc"
  ];
}
```

(Applying my suggestion requires no `Assisted-by` marks.)
