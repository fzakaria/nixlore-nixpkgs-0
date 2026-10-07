From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkinstall: 1.6.2 -> 1.8.3
Date: Wed, 07 Oct 2026 21:42:36 +0000
Message-ID: <571491.rc4212297349@nixpkgs.nixlore.dev>
In-Reply-To: <571491.patch.2e28f9685592@nixpkgs.nixlore.dev>
References: <571491@nixpkgs.nixlore.dev> <571491.patch.2e28f9685592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571491#discussion_r4212297349
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkinstall/package.nix b/pkgs/by-name/ch/checkinstall/package.nix
> @@ -1,69 +1,67 @@
> [...]
> -    # Fix BuildRoot handling in RPM builds.
> -    ./set-buildroot.patch
> -
> -    (fetchurl {
> -      url = "https://salsa.debian.org/debian/checkinstall/-/raw/7175ae9de0e45f42fdd7f185ab9a12043d5efeeb/debian/patches/0016-Define-_STAT_VER-_MKNOD_VER-locally-dropped-in-glibc.patch";
> -      hash = "sha256-InodEfvVMuN708yjXPrVXb+q8aUcyFhCLx35PHls0Eo=";
> +    # Stop access() from copying the file it asks about into the package.
> +    # Otherwise every tool `make install` runs ends up in the package.

```suggestion
    # Otherwise every tool `make install` runs ends up in the package.
    # Remove when updating to 1.8.4 or later.
```

to make it more likely these patches get removed eventually (especially for automated r-ryantm updates, where removal only happens once a human notices they're dead).
