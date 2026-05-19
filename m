From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: add macOS app bundles
Date: Tue, 19 May 2026 20:54:18 +0000
Message-ID: <522055.rc3269560655@nixpkgs.nixlore.dev>
In-Reply-To: <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev> <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055#discussion_r3269560655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -1,111 +1,126 @@
> [...]
> +        rev = "refs/tags/v${final.version}";
> +        hash = "sha256-8/yKy/oAPQkvNNQPWYCaHREHly7vJE63956ky0KVYI0=";
> +      };
>  
> -  src = fetchurl {
> -    url = "mirror://gnu/freedink/freedink-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-Xgs1rI9G17uH5lbv1fnHwqwabFGakI/FtYHlJleYEAI=";
> +      prePatch = "substituteInPlace Makefile --replace-fail /usr/local $out";

```suggestion
      postPatch = "substituteInPlace Makefile --replace-fail /usr/local $out";
```
