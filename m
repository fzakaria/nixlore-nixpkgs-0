From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Tue, 07 Jul 2026 07:49:56 +0000
Message-ID: <538641.rc3534583022@nixpkgs.nixlore.dev>
In-Reply-To: <538641.rc3532220585@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev> <538641.rc3532220585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641#discussion_r3534583022
X-GitHub-Login: caniko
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

Switched to `fetchpatch` from the merged upstream commit so the URL is the source of truth rather than a committed file.
