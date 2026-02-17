From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wibo: 0.6.14 -> 0.7.0
Date: Tue, 17 Feb 2026 17:58:39 +0000
Message-ID: <434120.rc2818334374@nixpkgs.nixlore.dev>
In-Reply-To: <434120.r3815461040@nixpkgs.nixlore.dev>
References: <434120@nixpkgs.nixlore.dev> <434120.r3815461040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434120#discussion_r2818334374
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wibo/default.nix b/pkgs/applications/emulators/wibo/default.nix
> @@ -3,27 +3,36 @@
> [...]
>    ];
>  
> +  buildInputs = [
> +    mimalloc
> +  ];
> +
> +  cmakeFlags = [
> +    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"

```suggestion
    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
```
