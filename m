From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.5
Date: Sun, 05 Apr 2026 15:05:04 +0000
Message-ID: <501635.rc3036967065@nixpkgs.nixlore.dev>
In-Reply-To: <501635.rc3036888884@nixpkgs.nixlore.dev>
References: <501635@nixpkgs.nixlore.dev> <501635.rc3036888884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501635#discussion_r3036967065
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -158,13 +158,38 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    '';
> 
>    postFixup = ''
> +    makeWrapperArgs="$makeWrapperArgs ''${qtWrapperArgs[*]}"
>      wrapPythonProgramsIn "$out/lib/pince" "$out ''${pythonPath[*]}"
> +
> +    cat > $out/bin/pince << 'EOF'
> +    #!/usr/bin/env bash

Using `/usr/bin/env bash` is the recommended approach for user's scripts that's not built by derivation, but derivation-built script should use full nix store path as their interpreter. You can check your nixos-generate-config, nixos-firewall-tool and many other scripts, they all begin with `#!/nix/store/...`.

There is a `patchShebangs` command in fixupPhase which will update any `#!/bin/...` or `#!/usr/bin/env ...` to the absolute store path. Implementation is [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh) and you can read the stdenv documentation about it [here](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md).

This is automatic in the fixupPhase, which means that if you have the script added at an earlier phase (e.g. in postInstall hook) then your script gets automatically treated.
