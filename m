From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Wed, 19 Aug 2026 12:02:29 +0000
Message-ID: <551844.rc3812754210@nixpkgs.nixlore.dev>
In-Reply-To: <551844.rc3806859214@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.rc3806859214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r3812754210
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -277,23 +321,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    qt6d3d11 = false;
> +
> +    # Android-only
> +    androidmedia = false;
> +    avtp = false;
> +    cuda-nvmm = false;
> +
> +    dts = enableGplPlugins && false; # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"

The idea was to point out that `dts` would be an `enableGplPlugins` enable if we ever get `libdca` packaged. I've moved `dts` and `iqa` to a section below to clarify this a bit better
