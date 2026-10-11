From: "legacynode" <legacynode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 21.0.0.0 -> 22.0.0.0
Date: Sun, 11 Oct 2026 08:43:06 +0000
Message-ID: <572369.rc4240921306@nixpkgs.nixlore.dev>
In-Reply-To: <572369.rc4238680553@nixpkgs.nixlore.dev>
References: <572369@nixpkgs.nixlore.dev> <572369.rc4238680553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572369#discussion_r4240921306
X-GitHub-Login: legacynode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -22,35 +24,36 @@
> [...]
>    postPatch = ''
> +    substituteInPlace cmake/installer_linux.cmake \
> +      --replace-fail 'DESTINATION "/usr/lib/systemd/system"' 'DESTINATION "lib/systemd/system"'
> +
> +    # CMAKE_INSTALL_LIBDIR is an absolute store path in Nix builds, but HyperHDR
> +    # constructs this RPATH as if it were relative to $ORIGIN.
> +    substituteInPlace sources/hyperhdr/CMakeLists.txt \
> +      --replace-fail 'set(rpath_libs_dir "$ORIGIN/../''${CMAKE_INSTALL_LIBDIR}/hyperhdr")' 'set(rpath_libs_dir "$ORIGIN/../lib/hyperhdr")'

I opened the upstream fix in awawa-dev/HyperHDR#1631. Itcomputes the library path relative to the installed binary, soit also supports absolute CMAKE_INSTALL_LIBDIR values.

Since that fix is not part of v22.0.0.0 yet, I kept the minimalNix-specific substitution for this update. I will remove it oncean upstream release includes the fix.
