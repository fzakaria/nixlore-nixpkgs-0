From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Fri, 14 Aug 2026 16:10:17 +0000
Message-ID: <428871.rc3785410576@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774297773@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774297773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3785410576
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -49,7 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
>    # https://github.com/madler/zlib/pull/1171
>    patches = [
>      ./export-variable.patch
> -  ];
> +  ]
> +  ++ lib.optional stdenv.hostPlatform.isMinGW ./mingw-shared.patch;

[Upstream PR filed](https://github.com/madler/zlib/pull/1296)
