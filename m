From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 16:41:00 +0000
Message-ID: <536489.rc3493299205@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3493299205
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +          for target in ${lib.escapeShellArgs installTargets}; do
> +            # Support globs by letting Bash evaluate them if the target exists
> +            if [ -e $target ]; then
> +              cp -r $target "$targetDir/"
> +            else
> +              echo "Warning: target $target not found."
> +            fi
> +          done

Have you tested the glob expansion?
By eyeball, the implementation doesn't seem to expand the globs.

If you would like to have the Bash-style expansion, [a StackOverflow answer suggests recommends `compgen -G`](https://unix.stackexchange.com/questions/34011/the-best-way-to-expand-glob-pattern/604085#604085):


```suggestion
          for _target in "${installTargets[@]}"; do
            {
              # Support globs using Bash's compgen built-in.
              compgen -G "$_target" \
                || echo "WARNING: $name: Target glob $_target does not match any files or directories." >&2
              # Keep the number of input files per batch under Bash's command length limitation.
            } | xargs cp -r -t "$targetDir"
          done
```

I'm fine with any implementation that do expand the globs.
