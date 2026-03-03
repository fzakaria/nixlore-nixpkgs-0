From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 15:29:26 +0000
Message-ID: <472655.rc2878945943@nixpkgs.nixlore.dev>
In-Reply-To: <472655.r3883352888@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.r3883352888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2878945943
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -97,6 +97,7 @@ mkDerivation (
>            done
>        fi
>  
> +      ${lib.optionalString (lib.hasAttr "devTools" args) ''devTools="${lib.concatStringsSep " " args.devTools}"''}

Although I understand what's done here now, I think it'd be easier to understand this change if you'd decouple it from `qtbase.nix` changes, since `qtbase` isn't being built by `qtModule`. In fact, I think this change should even come in a different PR, as it affects only `qt5` packages that use `qtModule`, and it should be coupled to `__structeredAttrs` changes to these modules.
