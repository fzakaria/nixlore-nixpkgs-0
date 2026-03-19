From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 19 Mar 2026 15:26:30 +0000
Message-ID: <501334.rc2960827989@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r2960827989
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,12 +105,46 @@ stdenv.mkDerivation rec {
> [...]
> +    #         echo "$i in $j: --------------------------------"
> +    #         grep -r "''${!i}" "''${!j}" || true
> +    #       fi
> +    #     done
> +    #   done
> +    + ''
> +      remove-references-to -t "$bin" -t "$dev" -t "$doc" -t "$man" $(find "$out"/lib -type f -name 'libmpi.so*')
> +      remove-references-to -t "$out" -t "$dev" -t "$doc" -t "$man" $(find "$bin"/bin -type f)

`remove-references-to -t "$out"` on files in the `bin` output will rewrite the `$out` store path hash inside those executables, which can break runtime behavior (e.g., invalidating RUNPATH/RPATH entries or any real prefix/libdir lookups). The `bin` output is expected to depend on `out` for the shared libraries, so avoid removing references to `$out`; limit this to references you truly want to drop (e.g. `$dev/$doc/$man`) or adjust the install layout to avoid embedding `$dev` in runtime binaries in the first place.
