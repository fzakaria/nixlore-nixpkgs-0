From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] fladder: init at 0.8.0
Date: Wed, 26 Nov 2025 11:44:46 +0000
Message-ID: <465019.rc2564666207@nixpkgs.nixlore.dev>
In-Reply-To: <465019.rc2564047207@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev> <465019.rc2564047207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019#discussion_r2564666207
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +
> +  # mimalloc required by media_kit_libs_linux
> +  mimalloc = fetchurl {
> +    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v2.1.2.tar.gz";
> +    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
> +  };
> +
> +  runtimeDependencies = [

I have reduced the number of dependencies. It might give some errors during build with mpv saying `libass is required for mpv` for example, but the package still builds and works.

With regards to the rest of the runtime dependencies you still see they are required by the application itself or else you will get errors during runtime.

Ex:

```sh
[        ] -- Extracting mimalloc-2.1.2.tar.gz...
[   +6 ms] -- Checking for module 'mpv'
[  +22 ms] --   Found mpv, version 2.5.0
[   +7 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
[   +8 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
[   +8 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
[   +8 ms] Package libass was not found in the pkg-config search path.
[        ] Perhaps you should add the directory containing `libass.pc'
[        ] to the PKG_CONFIG_PATH environment variable
[        ] Package 'libass', required by 'mpv', not found
[  +21 ms] -- Checking for module 'epoxy'
[  +21 ms] --   Found epoxy, version 1.5.10
```
