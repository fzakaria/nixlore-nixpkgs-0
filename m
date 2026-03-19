From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 19 Mar 2026 15:26:31 +0000
Message-ID: <501334.rc2960828043@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r2960828043
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,12 +105,46 @@ stdenv.mkDerivation rec {
> [...]
> +    #         grep -r "''${!i}" "''${!j}" || true
> +    #       fi
> +    #     done
> +    #   done
> +    + ''
> +      remove-references-to -t "$bin" -t "$dev" -t "$doc" -t "$man" $(find "$out"/lib -type f -name 'libmpi.so*')
> +      remove-references-to -t "$out" -t "$dev" -t "$doc" -t "$man" $(find "$bin"/bin -type f)
> +    '';

The `remove-references-to` calls are in `postInstall`, but later fixup steps (notably `patchelf`/RPATH setting in fixup hooks) can reintroduce store path references in the final binaries. If the goal is to eliminate cross-output references for closure-size/cycle reasons, this should run in `postFixup` so it operates on the final, patched artifacts.
