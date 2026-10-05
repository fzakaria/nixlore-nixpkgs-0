From: "jodizzle" <jodizzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: Wrap `passmenu` when installing extensions
Date: Mon, 05 Oct 2026 18:50:55 +0000
Message-ID: <570275.rc4187578299@nixpkgs.nixlore.dev>
In-Reply-To: <570275.rc4180328557@nixpkgs.nixlore.dev>
References: <570275@nixpkgs.nixlore.dev> <570275.rc4180328557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570275#discussion_r4187578299
X-GitHub-Login: jodizzle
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

Thanks for the catch.

Based on the rest of the file, I think it'd actually be better to use `lib.optionalString dmenuSupport`.  I pushed a fix.
