From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xvfb: convert build to meson
Date: Tue, 17 Feb 2026 18:56:16 +0000
Message-ID: <491422.rc2818582989@nixpkgs.nixlore.dev>
In-Reply-To: <491422.patch.61e2b545a069@nixpkgs.nixlore.dev>
References: <491422@nixpkgs.nixlore.dev> <491422.patch.61e2b545a069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491422#discussion_r2818582989
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
> @@ -60,20 +71,30 @@ stdenv.mkDerivation (finalAttrs: {
>      libxcb-keysyms
>      libxcb-render-util
>      libxcb-wm
> +    udev

does xvfb need udev support?

if yes then udev is linux only as well and upstream has an unreleased bugfix where udev support is not disabled on some platforms that don't have udev
so this needs what xorg-server got in a30434b78094bfa9ab169d2649dfef1a8109cb96
```nix
++ lib.optionals (!stdenv.hostPlatform.isLinux) [
  # fixed upstream (unreleased)
  "-Dudev=false"
  "-Dudev_kms=false"
];
```

also xorg-server has udev in `propagatedBuildInputs`, maybe should it be there for `xvfb` too


otherwise add
```nix
"-Dudev=false"
"-Dudev_kms=false"
```
for all platforms
