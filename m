From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimage: init at 0.12.3
Date: Fri, 06 Feb 2026 07:15:01 +0000
Message-ID: <483922.rc2772675538@nixpkgs.nixlore.dev>
In-Reply-To: <483922.patch.fb18cba307cf@nixpkgs.nixlore.dev>
References: <483922@nixpkgs.nixlore.dev> <483922.patch.fb18cba307cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483922#discussion_r2772675538
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimage/package.nix b/pkgs/by-name/ri/rimage/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # The explicit `patchFlags` can also be removed when this patch becomes obsolete.
> +    # <https://github.com/njaard/libavif-rs/issues/122>
> +    ./libaom-sys-0.17.2+libaom.3.11.0-cmake-nasm-fix.patch
> +  ];
> +
> +  patchFlags = [
> +    "-p1"
> +    "--directory=../${finalAttrs.pname}-${finalAttrs.version}-vendor"

```suggestion
    "--directory=../rimage-${finalAttrs.version}-vendor"
```

I think it's preffered tho hardcode values like this, but it's not required.
