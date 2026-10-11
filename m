From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build due to undefined reference
Date: Sun, 11 Oct 2026 19:52:03 +0000
Message-ID: <572905.rc4242981205@nixpkgs.nixlore.dev>
In-Reply-To: <572905.patch.3251b2bd20c1@nixpkgs.nixlore.dev>
References: <572905@nixpkgs.nixlore.dev> <572905.patch.3251b2bd20c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572905#discussion_r4242981205
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
> @@ -246,6 +246,13 @@ stdenv.mkDerivation (finalAttrs: {
>      # set install path of freedesktop files
>      substituteInPlace src/node/desktop/CMakeLists.txt \
>        --replace-fail "/usr/share" "$out/share"
> +
> +    # Prevent Boost.URL 1.92 linker error

```suggestion
    # Prevent Boost.URL linker error
```

nit: we are not on boost 1.92 here yet
