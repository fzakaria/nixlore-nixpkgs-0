From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 19:10:22 +0000
Message-ID: <498612.rc3066260347@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3065758530@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3065758530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3066260347
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/egl-wayland/package.nix b/pkgs/by-name/eg/egl-wayland/package.nix
> @@ -59,11 +62,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  __structuredAttrs = true;
> +
> +  postFixup = ''
> +    pushd $out/share/egl/egl_external_platform.d
> +    for f in *.json; do
> +      jq --arg lib "$out" \
> +        '.ICD.library_path |= $lib + "/lib/" + .' \
> +        "$f" | sponge "$f"

I have converted this into a setup hook in `eglexternalplatform`.
