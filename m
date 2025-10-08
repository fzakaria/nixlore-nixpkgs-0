From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Wed, 08 Oct 2025 14:20:02 +0000
Message-ID: <449925.rc2414035141@nixpkgs.nixlore.dev>
In-Reply-To: <449925.rc2414018330@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev> <449925.rc2414018330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#discussion_r2414035141
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raspi-utils/package.nix b/pkgs/by-name/ra/raspi-utils/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    # -DARM64=ON disables all targets that only build on 32-bit ARM; this allows
> +    # the package to build on aarch64 and other architectures.
> +    # May be unnecessary
> +    (lib.cmakeBool "ARM64" stdenv.hostPlatform.isAarch64)
> +    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}")

To avoid confusion with the comment that also says "May be unnecessary", I'm talking about the `CMAKE_INSTALL_PREFIX`.
