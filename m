From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] procps: use `systemdLibs`, minor cleanup
Date: Fri, 26 Sep 2025 03:11:28 +0000
Message-ID: <439832.rc2380746680@nixpkgs.nixlore.dev>
In-Reply-To: <439832.patch.c6e588c6caf9@nixpkgs.nixlore.dev>
References: <439832@nixpkgs.nixlore.dev> <439832.patch.c6e588c6caf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439832#discussion_r2380746680
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
> @@ -46,16 +46,20 @@ stdenv.mkDerivation rec {
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isMusl [ "--disable-w" ]
>    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "ac_cv_func_malloc_0_nonnull=yes"
>      "ac_cv_func_realloc_0_nonnull=yes"
>    ];
>  
>    installPhase = lib.optionalString watchOnly ''
> +    runHooks preInstall

Should be `runHook`: https://github.com/NixOS/nixpkgs/pull/446219
