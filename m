From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: reference executable with full path in desktop file
Date: Sun, 21 Jun 2026 13:17:23 +0000
Message-ID: <533413.rc3448473447@nixpkgs.nixlore.dev>
In-Reply-To: <533413.rc3448262725@nixpkgs.nixlore.dev>
References: <533413@nixpkgs.nixlore.dev> <533413.rc3448262725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533413#discussion_r3448473447
X-GitHub-Login: Sigmanificient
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

@doronbehar Upstream has added it following this issue: https://github.com/qtile/qtile/pull/5980 which sadly does not give much context about how to reproduce it. I'd like if you join the discord to discuss about it tho :)

The replace-silent has been set because while the patch is not needed yet, this will be the case on next release where it would be upgraded to a more robust replace. Meanwhile, it allows people that override qtile to use nixpkgs derivation directly by doing less manual work. I think see that has a huge burden tbh

I think that the general desktop path usage should be investigated to see whether is undercover a real issue, and get a path for more normalization. This is the kinda of kind things that i'd like to see a written definitive answer about!

Imho the `''${!outputBin}/bin/qtile` is nice to look forward to possible migration, i wasn't aware of this pattern. Although i think it might be a bit premature, because i dont see qtile been split soon and most package dont enforce such strictness (not a reason to be lenient i know :p)
