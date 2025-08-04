From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icestorm: 2020.12.04 -> 0-unstable-2025-06-03
Date: Mon, 04 Aug 2025 09:55:34 +0000
Message-ID: <430846.rc2250992303@nixpkgs.nixlore.dev>
In-Reply-To: <430846.patch.bffa59d5bc77@nixpkgs.nixlore.dev>
References: <430846@nixpkgs.nixlore.dev> <430846.patch.bffa59d5bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430846#discussion_r2250992303
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestorm/package.nix b/pkgs/by-name/ic/icestorm/package.nix
> @@ -18,44 +19,42 @@
> [...]
> -
> -    for x in icefuzz/Makefile icebox/Makefile icetime/Makefile; do
> -      substituteInPlace "$x" --replace python3 "${passthru.pythonInterp}"
> -    done
> -
>      for x in $(find . -type f -iname '*.py'); do
>        substituteInPlace "$x" \
>          --replace '/usr/bin/env python3' '${passthru.pythonInterp}'

```suggestion
        --replace-fail '/usr/bin/env python3' '${finalAttrs.passthru.pythonInterp}'
```
and so on (also replace-fail is preferred over plain replace, so one more thing to refresh)
