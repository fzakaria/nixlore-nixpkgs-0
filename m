From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 19 Mar 2026 16:18:04 +0000
Message-ID: <501334.rc2961188948@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r2961188948
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,11 +105,48 @@ stdenv.mkDerivation rec {
> [...]
> +  #         echo "$i in $j: --------------------------------"
> +  #         grep -r "''${!i}" "''${!j}" || true
> +  #       fi
> +  #     done
> +  #   done
> +  postFixup = ''
> +    remove-references-to -t "$bin" -t "$dev" -t "$doc" -t "$man" $(find "$out"/lib -type f -name 'libmpi.so*')
> +    remove-references-to -t "$dev" -t "$doc" -t "$man" $(find "$bin"/bin -type f)

Both `remove-references-to ... $(find ...)` invocations will error out if the `find` expands to no files (command substitution becomes empty), and the first `find` is Linux-specific (`libmpi.so*`). This is likely to break Darwin builds (MPICH uses `.dylib` naming) and any build variant where the expected files aren’t present. Collect matches into an array and only call `remove-references-to` when non-empty, and broaden the pattern to cover the platform’s shared library naming (e.g., `libmpi*${stdenv.hostPlatform.extensions.sharedLibrary}*` or separate `.so`/`.dylib` patterns).
