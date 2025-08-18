From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-user-share: Fix cross
Date: Mon, 18 Aug 2025 10:46:28 +0000
Message-ID: <434579.rc2282035902@nixpkgs.nixlore.dev>
In-Reply-To: <434579.patch.4c65774ecce1@nixpkgs.nixlore.dev>
References: <434579@nixpkgs.nixlore.dev> <434579.patch.4c65774ecce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434579#discussion_r2282035902
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-user-share/package.nix b/pkgs/by-name/gn/gnome-user-share/package.nix
> @@ -78,6 +78,14 @@ stdenv.mkDerivation (finalAttrs: {
>      glib
>    ];
>  
> +  postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''

This should be unconditional. Passing `--target` *or* setting `CARGO_BUILD_TARGET` makes cargo put build outputs in `$CARGO_TARGET_DIR/$cargoShortTarget`.

This breaks non-cross builds otherwise: https://logs.ofborg.org/?key=nixos/nixpkgs.434579&attempt_id=479a2cd0-5e8c-479b-bc1d-d7b37ae109f9
