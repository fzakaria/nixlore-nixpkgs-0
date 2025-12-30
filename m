From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Tue, 30 Dec 2025 19:04:35 +0000
Message-ID: <473153.rc2653656991@nixpkgs.nixlore.dev>
In-Reply-To: <473153.patch.578702242a9d@nixpkgs.nixlore.dev>
References: <473153@nixpkgs.nixlore.dev> <473153.patch.578702242a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153#discussion_r2653656991
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -59,28 +57,52 @@ stdenv.mkDerivation rec {
> [...]
> -      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
> +  # CMake doesn't define install target for LÖVE, so install manually
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/lib
> +    cp love $out/bin/
> +    cp libliblove.* $out/lib/

Isn't it liblove* not libliblove* ?
