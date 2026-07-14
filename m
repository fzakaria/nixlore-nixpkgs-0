From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Tue, 14 Jul 2026 11:21:43 +0000
Message-ID: <536489.rc3578499122@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3578499122
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +                echo "  Shell globs are not supported. If you intended this as a glob, use a Nix fileset or an explicit list of paths instead." >&2
> +                ;;
> +            esac
> +
> +            # Run in a subshell with failglob enabled to hide the default "no match:" bash crash.
> +            ( shopt -s failglob; cp -r -- "$target" "$targetDir/" ) \
> +              || { echo "ERROR: $name: target '$target' not found." >&2; exit 1; }
> +          done

In case you still want to support globs, here it is.

(Note that this implementation preserves no directory layout, neither does your implementation.
There are ways to preserve directory layout, which needs to be accompanied by something similar to `openscadRoot`.)

```suggestion
      # Use the interactive Bash shell (with readline support) for the compgen shell built-in.
      realBuilder = lib.getExe buildPackages.bash;

      installPhase =
        args.installPhase or ''
          runHook preInstall

          installDir="$out/share/openscad/libraries/$libName"
          mkdir -p "$installDir"

          for _target in "''${installTargets[@]}"; do
            _targetDirName="$(dirname "$_target")"
            _targetBaseName="$(basename "$_target")"
            # Support globs using Bash's compgen built-in.
            (
              if [[ "$_targetDirName" != "." ]]; then
                if ! cd "$_targetDirName"; then
                  echo "ERROR: $name: Fails to switch to the dirname of $_target -- $_targetDirName" >&2
                  exit 1
                fi
              fi
              if [[ "$_targetBaseName" == "." ]]; then
                echo "$_targetBaseName"
              else
                if ! compgen -G "$_targetBaseName"; then
                  echo "ERROR: $name: Glob $_target does not match any files or directories." >&2
                  exit 1
                fi
              fi
            # Keep the number of input files per batch under Bash's command length limitation.
            ) | xargs printf "$_targetDirName/%s\n" | xargs cp -r -t "$installDir"
          done
```
