From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 10:14:22 +0000
Message-ID: <453173.rc2442011547@nixpkgs.nixlore.dev>
In-Reply-To: <453173.patch.1bad2e068506@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev> <453173.patch.1bad2e068506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#discussion_r2442011547
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -73,10 +79,33 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      "-DENABLE_SYSTEM_LUA=ON"
> +  ]
> +  ++ lib.optional enableDevel [
> +    "-DBINARY_SUFFIX=-devel"

```suggestion
    "-DBINARY_SUFFIX=${suffix}"
```

Defaults to an emptry string on upstrean, so we can just set suffix directly unconditionally (and it won't change anything when it's empty)
