From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 11:07:03 +0000
Message-ID: <472655.rc2877626172@nixpkgs.nixlore.dev>
In-Reply-To: <472655.rc2874798254@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.rc2874798254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2877626172
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -531,9 +570,34 @@ stdenv.mkDerivation (
> [...]
> +                fix_qt_builtin_paths
> +                fix_qt_module_paths
> +                ;
> +              debug = debugSymbols;
> +            };
> +          } ../hooks/qtbase-setup-hook.sh;
> +        in
> +        "${hook}/nix-support/setup-hook";

Btw, this part is very similar to https://github.com/NixOS/nixpkgs/pull/472656 - qt5 needed a bit more cleanup though.
