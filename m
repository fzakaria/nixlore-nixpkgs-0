From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: fix intermittend build failure on aarch64
Date: Sat, 14 Nov 2026 09:23:12 +0000
Message-ID: <587688.rc4572780021@nixpkgs.nixlore.dev>
In-Reply-To: <587688.rc4571292457@nixpkgs.nixlore.dev>
References: <587688@nixpkgs.nixlore.dev> <587688.rc4571292457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587688#discussion_r4572780021
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
> @@ -28,6 +28,12 @@ python3Packages.buildPythonApplication rec {
> [...]
>      ./authlib.patch
> +    # the timeout for some tests is too tight, causing the build to fail
> +    # if the builder is too contested. the earliest example of these
> +    # intermittend failures i could find was
> +    # https://hydra.nixos.org/build/349689621/step/1/log/tail
> +    # See: https://github.com/element-hq/synapse/pull/20517
> +    ./0001-tests-raise-timeout-for-requests.patch
>    ];

fair enough
