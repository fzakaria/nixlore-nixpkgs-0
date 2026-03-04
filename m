From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Wed, 04 Mar 2026 16:44:22 +0000
Message-ID: <472655.rc2884880624@nixpkgs.nixlore.dev>
In-Reply-To: <472655.rc2878945943@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.rc2878945943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2884880624
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -97,6 +97,7 @@ mkDerivation (
>            done
>        fi
>  
> +      ${lib.optionalString (lib.hasAttr "devTools" args) ''devTools="${lib.concatStringsSep " " args.devTools}"''}

Fair enough. I've been testing with `nixpkgs.config.structuredAttrsByDefault = true;` so this was a required change for me when I was trying to compile qt5 stuff, but it's indeed not directly related to `qtbase`.

Moved that commit to #496613 and went through the modules to add some more fixes (since `qtModule` does a lot of the heavy lifting, most individual modules are trivially defined).
