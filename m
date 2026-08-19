From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Wed, 19 Aug 2026 13:22:46 +0000
Message-ID: <551916.rc3813339418@nixpkgs.nixlore.dev>
In-Reply-To: <551916.rc3812942927@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.rc3812942927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3813339418
X-GitHub-Login: Scrumplex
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

As far as I remember, package inputs aren't considered a stable interface in nixpkgs, so that should be okay. Optionally we could still accept the input but throw if it is set and inform users of the new interface.
