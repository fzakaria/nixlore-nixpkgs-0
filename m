From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: reference executable with full path in desktop file
Date: Sun, 21 Jun 2026 10:32:10 +0000
Message-ID: <533413.rc3448262725@nixpkgs.nixlore.dev>
In-Reply-To: <533413.patch.570477aae10b@nixpkgs.nixlore.dev>
References: <533413@nixpkgs.nixlore.dev> <533413.patch.570477aae10b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533413#discussion_r3448262725
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -205,7 +205,11 @@ buildPythonPackage (finalAttrs: {
>  
>    postInstall = ''
>      install resources/qtile.desktop -Dt $out/share/xsessions
> +    substituteInPlace $out/share/xsessions/qtile.desktop \
> +      --replace-quiet /usr/bin/qtile $out/bin/qtile

No way we are using `--replace-quiet`. We have to be sure whether the substitution is needed or not. If this is not needed now, don't add it, and patiently wait for it to be changed in the next release or whatever.

As for the substitution itself, I slightly prefer to replace `/usr/bin/qtile` with simply `qtile` - the way it use to be, and maybe even convince upstream that absolute paths are not needed in `desktop` files. On my system:

```
$ grep Exec=/nix/store/ /run/current-system/sw/share/applications/* | wc -l
21
```

V.s a total of:

```
$ grep Exec= /run/current-system/sw/share/applications/* | wc -l
216
```

Not sure why that is tolerable for NixOS, but I guess we should align with what's already a common pattern in Nixpkgs.

And lastly, even if I had agreed to this change, I'd use `''${!outputBin}/bin/qtile` instead of `$out/bin/qtile`, as the former will stay the same if all of a sudden multiple outputs will be used.
