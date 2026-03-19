From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 19 Mar 2026 16:18:03 +0000
Message-ID: <501334.rc2961188881@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r2961188881
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,11 +105,48 @@ stdenv.mkDerivation rec {
> [...]
> +      while read -rd "" file; do
> +        target_lib=$(readlink -f "$out/lib/$file")
> +        if [[ "$target_lib" == "$out/lib/"* ]]; then
> +          ln -sf "$out/lib/$(basename "$target_lib")" "$dev/lib/$file"
> +          unversioned_libs+=("$out/lib/$file")
> +        fi
> +      done < <(find "$out"/lib -maxdepth 1 -type l -name '*.so' -printf '%P\0')
> +      rm "''${unversioned_libs[@]}"

`rm "${unversioned_libs[@]}"` will fail when `unversioned_libs` is empty (e.g., on Darwin where the `find ... -name '*.so'` loop finds nothing, or if the package doesn’t produce any unversioned `.so` symlinks). Guard the removal (only run `rm` when the array has entries) and consider matching the platform’s shared-library extension (e.g., `.dylib`) so the loop actually populates on non-Linux platforms.
