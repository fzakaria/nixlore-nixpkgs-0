From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: remove cygwin from platforms
Date: Mon, 02 Mar 2026 13:54:06 +0000
Message-ID: <495348.rc2872590261@nixpkgs.nixlore.dev>
In-Reply-To: <495348.rc2869704161@nixpkgs.nixlore.dev>
References: <495348@nixpkgs.nixlore.dev> <495348.rc2869704161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495348#discussion_r2872590261
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -124,7 +124,7 @@ let
>        description = "Tcl scripting language";
>        homepage = "https://www.tcl.tk/";
>        license = lib.licenses.tcltk;
> -      platforms = lib.platforms.all;
> +      platforms = lib.subtractLists lib.platforms.cygwin lib.platforms.all;

My motivation was to disable tcl support in sqlite.  I don't think it would be acceptable to use broken for that.

Here's an alternate WIP PR to actually fix tcl on cygwin:

https://github.com/NixOS/nixpkgs/pull/495836

If we decide to go the metadata route, `badPlatforms` does seem like a better option.  I'll update this PR to do that.
