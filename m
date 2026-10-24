From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rshim-user-space: fix build
Date: Sat, 24 Oct 2026 03:06:33 +0000
Message-ID: <575373.rc4365776310@nixpkgs.nixlore.dev>
In-Reply-To: <575373.patch.9f45413d781d@nixpkgs.nixlore.dev>
References: <575373@nixpkgs.nixlore.dev> <575373.patch.9f45413d781d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575373#discussion_r4365776310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
> @@ -56,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/Mellanox/rshim-user-space/pull/363
>      # Fix console handling under glibc >= 2.42 where struct termio was removed.
>      ./fix-console-handling.patch
> +  ]
> +  # https://github.com/Mellanox/rshim-user-space/pull/451
> +  ++ lib.optionals stdenv.hostPlatform.isMusl [

We want to make patches unconditional or they will rot
