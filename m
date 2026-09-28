From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.blt: init at 2.5.3
Date: Mon, 28 Sep 2026 09:54:26 +0000
Message-ID: <567657.rc4120799826@nixpkgs.nixlore.dev>
In-Reply-To: <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev> <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657#discussion_r4120799826
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  preFixup = ''
> +    substituteInPlace $out/lib/blt${majorMinor finalAttrs.version}/pkgIndex.tcl \
> +     --replace-fail '@BLT_PATCH_LEVEL@' ${lib.strings.escapeShellArg finalAttrs.version}
> +  '';
> +
> +  meta = {
> +    homepage = "https://sourceforge.net/projects/wize/";
> +    description = "BLT for Tcl/Tk with patches from Debian";

Let's write what this package is for instead of repeating the name. I don't think it's necessary to mention the patches since debian is pretty much the new upstream now.

from debian:

```suggestion
    description = "Graphics extension library for Tcl/Tk";
```

or from the official website


```suggestion
    description = "Extension to the Tk toolkit, adding new widgets, geometry managers, and miscellaneous commands";
```
