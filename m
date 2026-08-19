From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Wed, 19 Aug 2026 22:55:54 +0000
Message-ID: <551916.rc3817344530@nixpkgs.nixlore.dev>
In-Reply-To: <551916.rc3812942927@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.rc3812942927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3817344530
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
> @@ -9,26 +10,34 @@
> [...]
> -      url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
> -      hash = "sha256-p1x1UAuXLG0MpYcyrssudKwpCRlKAPPxrv7UFyPe2lI=";
> -    };
> -
>      preFixup = ''
>        substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
> -        --replace-fail "${finalAttrs.version}" "${steamDisplayName}"
> +        --replace-fail "$toolName" "${steamDisplayName}"

This is a good idea, without a `throw` users of the current `steamDisplayName` interface may have unexpected problems. IIRC, Steam will just "forget" the proton version when it's name changes, which would lead to games set to use this proton to silently fail to launch.

I've forced pushed a simple `assert` to handle this. `dwproton-bin` can still use the current `override` and can now also use `overrideAttrs`, so it doesn't break anything there.
