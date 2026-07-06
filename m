From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Mon, 06 Jul 2026 21:44:46 +0000
Message-ID: <538641.rc3532220585@nixpkgs.nixlore.dev>
In-Reply-To: <538641.patch.2e80916977b0@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev> <538641.patch.2e80916977b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641#discussion_r3532220585
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -86,9 +83,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  patches = [
> +    # testprocess: handle asynchronous exec failure for missing executables.
> +    # On aarch64 QEMU-user under Nix sandbox, SDL_CreateProcess may return a
> +    # process instead of failing synchronously.  Accept both paths.
> +    # https://github.com/libsdl-org/SDL/pull/15938
> +    ./testprocess-async-exec-failure.patch
> +  ];
> +

it seems the PR is merged, can you `fetchpatch` this?
