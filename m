From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Wed, 19 Aug 2026 12:31:03 +0000
Message-ID: <551916.rc3812942927@nixpkgs.nixlore.dev>
In-Reply-To: <551916.patch.6c6a3788df46@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.patch.6c6a3788df46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3812942927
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

Hmm. Perhaps we should add `steamDisplayName` as an attribute to proton-ge-bin as well so we don't need to define this preFixup again.
