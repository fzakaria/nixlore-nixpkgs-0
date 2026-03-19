From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyphone: fix lrelease path in Makefile
Date: Thu, 19 Mar 2026 00:47:25 +0000
Message-ID: <499342.rc2957069307@nixpkgs.nixlore.dev>
In-Reply-To: <499342.patch.ddc350c6c0ac@nixpkgs.nixlore.dev>
References: <499342@nixpkgs.nixlore.dev> <499342.patch.ddc350c6c0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499342#discussion_r2957069307
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polyphone/package.nix b/pkgs/by-name/po/polyphone/package.nix
> @@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postConfigure = ''
>      # Work around https://github.com/NixOS/nixpkgs/issues/214765
>      substituteInPlace Makefile \
> -      --replace-fail "$(dirname $QMAKE)/lrelease" "${lib.getBin kdePackages.qttools}/bin/lrelease"
> +      --replace-fail "${lib.getBin kdePackages.qtbase}/bin/lrelease" "${lib.getBin kdePackages.qttools}/bin/lrelease"

```suggestion
      --replace-fail "${lib.getExe' kdePackages.qtbase "lrelease"}" "${lib.getBin kdePackages.qttools}/bin/lrelease"
```
