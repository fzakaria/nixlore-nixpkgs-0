From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 18.22.2 -> 19.0.0
Date: Fri, 20 Nov 2026 10:49:50 +0000
Message-ID: <590215.rc4641523862@nixpkgs.nixlore.dev>
In-Reply-To: <590215.rc4624240138@nixpkgs.nixlore.dev>
References: <590215@nixpkgs.nixlore.dev> <590215.rc4624240138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590215#discussion_r4641523862
X-GitHub-Login: Malix-Labs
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

Perhaps

But theoretically, the desktop would already have pipewire anyway, or at least most of the time
