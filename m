From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openloco: support darwin
Date: Thu, 13 Aug 2026 09:06:00 +0000
Message-ID: <552125.rc3773940711@nixpkgs.nixlore.dev>
In-Reply-To: <552125.patch.a1727451f92b@nixpkgs.nixlore.dev>
References: <552125@nixpkgs.nixlore.dev> <552125.patch.a1727451f92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552125#discussion_r3773940711
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
> @@ -74,14 +83,24 @@ stdenv.mkDerivation rec {
> [...]
>      yaml-cpp
>      fmt_11
> +  ]
> +  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
>      libx11
>    ];
>  
> +  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''

Hmm, defining `installPhase` as an empty string on Linux is probably not a good idea?
