From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: fix tests on sandboxed Darwin with recent Nix/Lix
Date: Sat, 14 Feb 2026 13:43:54 +0000
Message-ID: <429415.rc2807505377@nixpkgs.nixlore.dev>
In-Reply-To: <429415.patch.d06c035d0051@nixpkgs.nixlore.dev>
References: <429415@nixpkgs.nixlore.dev> <429415.patch.d06c035d0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429415#discussion_r2807505377
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
> @@ -34,6 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    #
> +    # Remove on next release.
> +    (fetchpatch {
> +      url = "https://github.com/libuv/libuv/commit/8aad181416c289bdf5afb221ff24f55c5f39039b.patch";
> +      hash = "sha256-9+cYyQrS3wBHpW598AtSw5WMBwfl/Mycw7P4HpX9DRQ=";
> +    })
> +  ];
> +

I am surprised that this was necessary, as I was able to build uv on darwin locally with the sandbox on and lix 2.94 with no problems beforehand (and still right now).

Am I missing a setting that allows me to reproduce the problem this fixes?
