From: "samunemeth" <samunemeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: reference executable with full path in desktop file
Date: Sun, 21 Jun 2026 16:04:56 +0000
Message-ID: <533413.rc3448696278@nixpkgs.nixlore.dev>
In-Reply-To: <533413.rc3448262725@nixpkgs.nixlore.dev>
References: <533413@nixpkgs.nixlore.dev> <533413.rc3448262725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533413#discussion_r3448696278
X-GitHub-Login: samunemeth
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

I think you raise very good points. First of all I have to say that I got the idea for using `$out/bin/qtile` from other packages, but I prefer your suggestion of `''${!outputBin}/bin/qtile`.

This was proposed now as the change to the path broke the flake for Qtile, and we wanted to resolve it
as swiftly as possible. On second thought, it might be a better idea to try to solve it temporarily in the flake,
and do this change here sometime before the next version bump for Qtile. In that case, we will be able
to use `--replace-fail` for better robustness.

I will discuss with other Qtile maintainers about how we should proceed with this.
