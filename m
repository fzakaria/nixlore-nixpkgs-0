From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 19 Mar 2026 15:26:31 +0000
Message-ID: <501334.rc2960828075@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r2960828075
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -84,12 +105,46 @@ stdenv.mkDerivation rec {
> [...]
> +      find "$out"/lib -maxdepth 1 -type l -name '*.so' -printf '%P\0' | while read -rd "" file; do
> +        ln -s "$out/lib/$(readlink "$out/lib/$file")" "$dev/lib/$file"
> +      done
> +    ''
> +    # Move whatever's left in $out/bin into $bin.
> +    # + ''
> +    #   mv "$out"/bin/* "$bin"
> +    # ''

This comment block refers to moving leftover binaries from `$out/bin` into `$bin`, but with multiple outputs enabled `--bindir` is already configured to install into the `bin` output (via `multiple-outputs.sh`). Leaving this commented code as-is is misleading; either remove it or update it to describe the actual install/move behavior.
