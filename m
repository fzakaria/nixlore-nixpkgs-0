From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin-desktop: init at 0.1.3
Date: Sun, 05 Oct 2025 04:49:42 +0000
Message-ID: <448422.rc2404274701@nixpkgs.nixlore.dev>
In-Reply-To: <448422.rc2403714335@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev> <448422.rc2403714335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422#discussion_r2404274701
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +        echo "  Setting rpath..."
> +        patchelf --set-rpath ${lib.makeLibraryPath buildInputs} "$bin" || echo "  Failed to set rpath"
> +
> +        echo "  Shrinking rpath..."
> +        patchelf --shrink-rpath "$bin" || echo "  Failed to shrink rpath"
> +      fi
> +    done

I attempted to remove this section but failed to get the package to build successfully. I would like to leave this is until I can trim this down. The build would succeed with just the patchelf statements, but the binary would fail to run:

```bash

Could not start dynamically linked executable: ./result/bin/atuin-desktop
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld


```
