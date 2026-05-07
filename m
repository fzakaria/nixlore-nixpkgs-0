From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: fix eval for non-glibc systems (e.g. musl)
Date: Thu, 07 May 2026 17:45:27 +0000
Message-ID: <514825.rc3203568672@nixpkgs.nixlore.dev>
In-Reply-To: <514825.rc3178002173@nixpkgs.nixlore.dev>
References: <514825@nixpkgs.nixlore.dev> <514825.rc3178002173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514825#discussion_r3203568672
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/includes.nix b/nixos/modules/security/apparmor/includes.nix
> @@ -95,7 +95,9 @@ in
>        include "${pkgs.apparmor-profiles}/etc/apparmor.d/abstractions/base"
>        ${pkgs.stdenv.cc.libc}/share/locale/** r,
>        ${pkgs.stdenv.cc.libc}/share/locale.alias r,
> -      ${config.i18n.glibcLocales}/lib/locale/locale-archive r,
> +      ${lib.optionalString (
> +        config.i18n.glibcLocales != null
> +      ) "${config.i18n.glibcLocales}/lib/locale/locale-archive r,"}

blank lines are valid. `${roddhjav-apparmor-rules}/etc/apparmor.d/profiles-g-l/hostname` includes empty lines of this sort: i have apparmor deployed on both glibc & musl machines (with this glibcLocales PR applied); `apparmor_status` confirms its loaded & `apparmor.service` doesn't show any errors.
