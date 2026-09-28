From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.blt: init at 2.5.3
Date: Mon, 28 Sep 2026 09:46:12 +0000
Message-ID: <567657.rc4120707129@nixpkgs.nixlore.dev>
In-Reply-To: <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev> <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657#discussion_r4120707129
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    substituteInPlace configure --replace-fail 'ac_cv_sizeof_void_p=0' \
> +      'ac_cv_sizeof_void_p=${
> +        if stdenv.hostPlatform.is32bit then
> +          "4"
> +        else if stdenv.hostPlatform.is64bit then
> +          "8"
> +        else
> +          abort "only 32 bit and 64 bit is supported"

add some context about the error
```suggestion
          abort "tclPackages.blt only supports 32 bit and 64 bit"
```
