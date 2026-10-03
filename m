From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wusel: init of package and module
Date: Sat, 03 Oct 2026 16:45:33 +0000
Message-ID: <562467.rc4173975947@nixpkgs.nixlore.dev>
In-Reply-To: <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev> <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467#discussion_r4173975947
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  # Building every test pulls in the FUSE mount's end-to-end tests which
> +  # need /dev/fuse and a writable cache. The build sandbox has neither.
> +  doCheck = false;
> +
> +  # Build the C Nautilus extension (Makefile-driven) and stage every file
> +  # the upstream packaging scripts install. The source tree is read-only
> +  # in the nix store, so copy the Makefile + sources to a writable dir first.
> +  preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''

I think this whole block can be simplified by avoiding using `$src`.

This avoids the issue of copying to a hardcoded `/tmp` path entirely.

```nix
  # Build the C Nautilus extension (Makefile-driven) and stage every file
  # the upstream packaging scripts install. stdenv's unpackPhase has already
  # chmod'ed the unpacked source tree writable, so build in place instead of
  # copying out of the read-only $src store path.
  preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
    make -C integration/nautilus PKG=libnautilus-extension-4
  '';
```
