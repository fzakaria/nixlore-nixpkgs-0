From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Thu, 01 Oct 2026 17:42:43 +0000
Message-ID: <553394.rc4158553855@nixpkgs.nixlore.dev>
In-Reply-To: <553394.rc4123968419@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.rc4123968419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4158553855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,36 +117,43 @@ stdenv.mkDerivation rec {
> [...]
> +      qcam = withQcam;
> +      apps-output-dng = withQcam;
> +      cam-output-sdl2 = withQcam;
> +      cam-jpeg = withQcam;
> +      softisp-gpu = withSoftispGPU;
> +      libunwind = false;
> +      libdw = false;
> +      lc-compliance = true;

> if it's a feature that depends on certain build inputs being present. The rationale is that Meson suddenly not picking up a build input and silently disabling a feature (and vice versa) is a undetected breaking change

This cannot happen since we [pass `-Dauto_features=enabled`](https://github.com/NixOS/nixpkgs/blob/05b932236925c44d382ac8b256e5575c212c5dff/pkgs/by-name/me/meson/setup-hook.sh#L24). The argument will force Meson, to force all [features](https://mesonbuild.com/Build-options.html#features) that default to `auto` to be `enabled`, no matter if the dependency is present.

The only way this could fail would be if upstream changes the default to `disabled`, but then we will deviate from the upstream defaults, which we would probably like to fix anyway.
