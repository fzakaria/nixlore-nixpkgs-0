From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 18.22.2 -> 19.0.0
Date: Fri, 20 Nov 2026 14:55:12 +0000
Message-ID: <590215.rc4643904920@nixpkgs.nixlore.dev>
In-Reply-To: <590215.rc4624240138@nixpkgs.nixlore.dev>
References: <590215@nixpkgs.nixlore.dev> <590215.rc4624240138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590215#discussion_r4643904920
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

I'm thinking of adding a separate top-level regardless. The question is, is pipewire on by default (and add an ompMinimal) or off by default (and add ompFull).

We can also probably gate pulse+alsa the same way.
