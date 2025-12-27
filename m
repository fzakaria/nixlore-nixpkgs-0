From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrdao: 1.2.5 -> 1.2.6
Date: Sat, 27 Dec 2025 00:45:30 +0000
Message-ID: <472764.rc2648783871@nixpkgs.nixlore.dev>
In-Reply-To: <472764.patch.680261de1b39@nixpkgs.nixlore.dev>
References: <472764@nixpkgs.nixlore.dev> <472764.patch.680261de1b39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472764#discussion_r2648783871
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdrdao/package.nix b/pkgs/by-name/cd/cdrdao/package.nix
> @@ -38,22 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> 
> -  patches = [
> -    # Fix build on macOS SDK < 12
> -    # https://github.com/cdrdao/cdrdao/pull/19
> -    (fetchpatch {
> -      url = "https://github.com/cdrdao/cdrdao/commit/105d72a61f510e3c47626476f9bbc9516f824ede.patch";
> -      hash = "sha256-NVIw59CSrc/HcslhfbYQNK/qSmD4QbfuV8hWYhWelX4=";
> -    })

I was skeptical of this change, because it's not merged in and I don't see mac specific notes in the release, but this fixed a build failure and currently it builds, so should be safe to remove.
