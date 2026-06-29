From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thorium-reader: add `.app` bundle on macOS
Date: Mon, 29 Jun 2026 09:39:38 +0000
Message-ID: <536588.rc3490708814@nixpkgs.nixlore.dev>
In-Reply-To: <536588.patch.640e8731f3d3@nixpkgs.nixlore.dev>
References: <536588@nixpkgs.nixlore.dev> <536588.patch.640e8731f3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536588#discussion_r3490708814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
> @@ -24,23 +27,40 @@ buildNpmPackage (finalAttrs: {
> [...]
>  
>    env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  # makeBinaryWrapper is preferred on Darwin since the OS may confuse itself
> +  # into thinking it needs Rosetta 2 if it encounters a non-MachO executable
> +  # in a .app bundle
>  
> +  # Simultaneously, we need makeShellWrapper on linux platforms to pass
> +  # electron-specific flags.

```suggestion
  # makeBinaryWrapper is required on Darwin since MacOS is confuses itself
  # into thinking it needs Rosetta 2 if it encounters a non-MachO executable
  # in a .app bundle.
  # Simultaneously, we need makeShellWrapper on linux platforms to pass
  # electron-specific flags.
```
