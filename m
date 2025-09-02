From: "Aceroph" <Aceroph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Tue, 02 Sep 2025 01:19:07 +0000
Message-ID: <438978.rc2314721882@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc2314584530@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc2314584530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2314721882
X-GitHub-Login: Aceroph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  stdenv,
> +  xorg,
> +  build ? "103187",
> +  libraries ? [ ],
> +  platform ? "linux-x86-64",
> +  version ? "19.05",

- i cannot use `stdenv.hostPlatform.system`, it would output `x86_64-linux`, and eiffelstudio wants `linux-x86-64`, the naming convention is different.
- libraries are other packages (which im putting under `eiffelPackages` in another branch but it wont be published soon, its untested) and they need to be put under the `contrib/library` folder within the source, so they gotta be symlinked when building
- `build` is simply the build number used when retrieving the source code, its not used anywhere else
