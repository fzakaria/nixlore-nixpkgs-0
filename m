From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Wed, 19 Aug 2026 12:05:46 +0000
Message-ID: <551844.rc3812776891@nixpkgs.nixlore.dev>
In-Reply-To: <551844.rc3806872466@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.rc3806872466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r3812776891
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -277,23 +321,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    androidmedia = false;
> +    avtp = false;
> +    cuda-nvmm = false;
> +
> +    dts = enableGplPlugins && false; # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
> +    zbar = enableZbar;
> +    faac = faacSupport;
> +    iqa = enableGplPlugins && false; # required `dssim` library not packaging in nixpkgs as of writing, also this is AGPL so update license when adding support

Good point- to give some context, our `enableGplPlugins` flag kind of corresponds to the meson `gpl` option, which upstream describes as "Allow build plugins that have (A)GPL-licensed dependencies". And upstream includes `iqa` in the group of plugins that require `enableGplPlugins` to be enabled.
But as written above regarding `dts`, I've moved these to plugins to another section below to point out the licensing angle, and removed the confusing `enableGplPlugins` condition. After all, they are pretty much only included here in `mesonFlags` as documentation why they're disabled.
