From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 18.22.2 -> 19.0.0
Date: Thu, 19 Nov 2026 04:13:51 +0000
Message-ID: <590215.rc4624240138@nixpkgs.nixlore.dev>
In-Reply-To: <590215.patch.caa906b61634@nixpkgs.nixlore.dev>
References: <590215@nixpkgs.nixlore.dev> <590215.patch.caa906b61634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590215#discussion_r4624240138
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -131,8 +131,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
> +
> +  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux (
> +    [
> +      "${lib.getLib libpulseaudio}/lib"
> +      "${lib.getLib alsa-lib}/lib"
> +    ]
> +    ++ lib.optionals pipewireSupport [ "${lib.getLib pipewire}/lib" ]

pipewire adds over 500MB to the closure. I wonder if we should disable it by default, maybe with an ompFull attribute to get it prebuilt?
