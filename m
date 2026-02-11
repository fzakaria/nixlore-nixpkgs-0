From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _7zz: 25.01 -> 26.00, enable asm, _7zip-zstd: init at 25.01-v1.5.7-R4
Date: Wed, 11 Feb 2026 15:11:43 +0000
Message-ID: <489204.rc2793838164@nixpkgs.nixlore.dev>
In-Reply-To: <489204.patch.f62766439bae@nixpkgs.nixlore.dev>
References: <489204@nixpkgs.nixlore.dev> <489204.patch.f62766439bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489204#discussion_r2793838164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zip-zstd/package.nix b/pkgs/by-name/_7/_7zip-zstd/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    "MY_ASM=uasm"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isx86 && !useAsmc && !useUasm) [
> +    "USE_ASM="
> +  ]
> +  ++ lib.optionals (!enableUnfree) [ "DISABLE_RAR_COMPRESS=true" ]
> +  ++ lib.optionals (stdenv.cc.isClang) [ "FLAGS_FLTO=-flto=thin" ]
> +  # ++ lib.optionals (stdenv.hostPlatform.isMinGW) [

We should leave an actionable to do here what is missing for mingw or we remove the commented code.
