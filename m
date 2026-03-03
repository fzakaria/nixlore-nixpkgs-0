From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 10:53:06 +0000
Message-ID: <472655.rc2877562862@nixpkgs.nixlore.dev>
In-Reply-To: <472655.rc2874781771@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.rc2874781771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2877562862
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -192,25 +224,23 @@ stdenv.mkDerivation (
> [...]
> +                --subst-var-by qtQmlPrefix ${qtQmlPrefix} \
> +                --subst-var-by qtDocPrefix ${qtDocPrefix}
>          done
>  
> -        substituteInPlace configure --replace /bin/pwd pwd
> -        substituteInPlace src/corelib/global/global.pri --replace /bin/ls ${coreutils}/bin/ls
> +        substituteInPlace configure --replace-fail /bin/pwd pwd
> +        substituteInPlace src/corelib/global/global.pri --replace-fail /bin/ls ${coreutils}/bin/ls

Done.
