From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Mon, 02 Mar 2026 21:41:05 +0000
Message-ID: <472655.rc2874798254@nixpkgs.nixlore.dev>
In-Reply-To: <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2874798254
X-GitHub-Login: doronbehar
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

How come it worked before without these substitutions?
