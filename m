From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rtkit: 0.13 -> 0.14, refactor; nixos/rtkit: refactor
Date: Sun, 28 Dec 2025 13:26:09 +0000
Message-ID: <470633.rc2649702040@nixpkgs.nixlore.dev>
In-Reply-To: <470633.rc2649681353@nixpkgs.nixlore.dev>
References: <470633@nixpkgs.nixlore.dev> <470633.rc2649681353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470633#discussion_r2649702040
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
> @@ -52,14 +49,23 @@ stdenv.mkDerivation {
>      "-Dsystemd_systemunitdir=${placeholder "out"}/etc/systemd/system"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace-fail "sysusersdir = '''" \
> +      "sysusersdir = '${placeholder "out"}/lib/sysusers.d'"

This would be cleaner, thanks for taking care of this upstream.
