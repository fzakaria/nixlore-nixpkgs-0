From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 10:57:17 +0000
Message-ID: <472655.rc2877581951@nixpkgs.nixlore.dev>
In-Reply-To: <472655.rc2874798254@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.rc2874798254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2877581951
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

In `pkgs/stdenv/generic/setup.sh` there is an [automagical invocation](https://github.com/NixOS/nixpkgs/blob/4f9d049de81b8fadd4868c7b8274124fd46d4417/pkgs/stdenv/generic/setup.sh#L1625-L1628) of the [evil](https://github.com/NixOS/nixpkgs/issues/237216) `substituteAll` function, so the hook gets its substitutions done. However, this relies on environment variables being around, which they no longer are after `__structuredAttrs = true;`, so moving to explicit substitutions is an important goal of this PR.
