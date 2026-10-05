From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Wrap `passmenu` when installing extensions
Date: Mon, 05 Oct 2026 02:30:26 +0000
Message-ID: <570275.rc4180328557@nixpkgs.nixlore.dev>
In-Reply-To: <570275.patch.39aecb710a8d@nixpkgs.nixlore.dev>
References: <570275@nixpkgs.nixlore.dev> <570275.patch.39aecb710a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570275#discussion_r4180328557
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
> @@ -75,6 +75,9 @@ let
>  
>          wrapProgram $out/bin/pass \
>            --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"
> +
> +        wrapProgram $out/bin/passmenu \
> +          --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"

`$out/bin/passmenu` doesn't exist when `dmenuSupport = false` (e.g. `pass-nodmenu`), so this unconditional wrap breaks `pass-nodmenu.withExtensions`.

```suggestion
        if [ -e $out/bin/passmenu ]; then
          wrapProgram $out/bin/passmenu \
            --set SYSTEM_EXTENSION_DIR "$out/lib/password-store/extensions"
        fi
```
