From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: get rid of readline segfault
Date: Wed, 30 Jul 2025 13:10:48 +0000
Message-ID: <429221.rc2242644954@nixpkgs.nixlore.dev>
In-Reply-To: <429221.patch.a9238a1e6f66@nixpkgs.nixlore.dev>
References: <429221@nixpkgs.nixlore.dev> <429221.patch.a9238a1e6f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429221#discussion_r2242644954
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iwd/package.nix b/pkgs/by-name/iw/iwd/package.nix
> @@ -13,6 +14,23 @@
>    gitUpdater,
>  }:
>  
> +let
> +  readline-patch = fetchpatch {
> +    url = "https://lists.gnu.org/archive/html/bug-readline/2025-07/txtmA7rksnmmi.txt";
> +    hash = "sha256-GIuZWC+dMenBjdPkqQOsX7TI4mUgfPwh/CfzLtTuang=";

```suggestion
    hash = "sha256-QSS1GUJ2i/bF2ksvUtw27oqFHuTHALi+7QwxMFt9ZaM=";
    stripLen = 2;
```

This saves us from invoking `patch` in `postPatch`.
