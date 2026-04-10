From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 17:19:43 +0000
Message-ID: <498612.rc3065758530@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.92e9c74a24c9@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.92e9c74a24c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3065758530
X-GitHub-Login: SomeoneSerge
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

Non-blocker/just an observation: you do this in 3+ places, almost warrants dedicating a wrapper with a unit test
