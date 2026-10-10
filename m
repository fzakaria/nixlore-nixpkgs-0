From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 21.0.0.0 -> 22.0.0.0
Date: Sat, 10 Oct 2026 18:10:59 +0000
Message-ID: <572369.rc4238680553@nixpkgs.nixlore.dev>
In-Reply-To: <572369.patch.ffc887e92a61@nixpkgs.nixlore.dev>
References: <572369@nixpkgs.nixlore.dev> <572369.patch.ffc887e92a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572369#discussion_r4238680553
X-GitHub-Login: hatch01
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

Replacing ${CMAKE_INSTALL_LIBDIR} with a literal lib works, but an upstream fix would be better, for example, using CMAKE_INSTALL_FULL_LIBDIR semantics. If you are motivated, you can open an upstream PR for this (awawa-dev is usually very welcome to PRs related to packaging).
