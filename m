From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: add manual entry
Date: Sat, 02 Aug 2025 02:51:07 +0000
Message-ID: <430257.rc2249092607@nixpkgs.nixlore.dev>
In-Reply-To: <430257.rc2249091989@nixpkgs.nixlore.dev>
References: <430257@nixpkgs.nixlore.dev> <430257.rc2249091989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430257#discussion_r2249092607
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -66,6 +66,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    meta = {
>      description = "Extremely fast Python package installer and resolver, written in Rust";
> +    longDescription = ''
> +      `uv` manages project dependencies and environments, with support for lockfiles, workspaces, and more.
> +
> +      When running `uv` on NixOS systems, make sure to use `UV_PYTHON` or `--python`, where applicable, to pass a path to a compatible interpreter
> +      via dev-shell (e.g. `UV_PYTHON=''${pkgs.python313}`), .env file, or from the command line, as NixOS cannot run dynamically
> +      linked executables intended for generic Linux environments out of the box.

It was my understanding that `UV_PYTHON` leads to `uv` not downloading other binaries.
I am not opposed to a Nixpkgs manual entry, however.
There was a lengthy discussion here: https://github.com/NixOS/nixpkgs/pull/429813
