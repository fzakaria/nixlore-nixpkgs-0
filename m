From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-fontconfig: fix build issue with dejavu
Date: Mon, 27 Jul 2026 17:25:08 +0000
Message-ID: <525462.rc3659450046@nixpkgs.nixlore.dev>
In-Reply-To: <525462.patch.df4c0f6f2dec@nixpkgs.nixlore.dev>
References: <525462@nixpkgs.nixlore.dev> <525462.patch.df4c0f6f2dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525462#discussion_r3659450046
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
> @@ -18,7 +18,11 @@
>  }:
>  
>  let
> -  fontsConf = makeFontsConf { fontDirectories = [ freefont_ttf ]; };
> +  dejavuSerifRegular = runCommand "dejavu-serif-regular" { } ''

Any such change should be made in the upstream app.

Claude is like a megaphone -- it will amplify what you tell it without any reasoning. In this case, it made a wildly incorrect change.

Revert the whole thing, then disable the failing test(s) and include https://github.com/lilydjwg/python-fontconfig/issues/16 in a comment above those changes.
