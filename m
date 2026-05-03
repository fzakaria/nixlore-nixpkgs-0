From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: fix eval for non-glibc systems (e.g. musl)
Date: Sun, 03 May 2026 10:57:52 +0000
Message-ID: <514825.rc3178002173@nixpkgs.nixlore.dev>
In-Reply-To: <514825.patch.cce4239d6813@nixpkgs.nixlore.dev>
References: <514825@nixpkgs.nixlore.dev> <514825.patch.cce4239d6813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514825#discussion_r3178002173
X-GitHub-Login: alyssais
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

Are blank lines definitely valid? From the [grammar](https://manpages.ubuntu.com/manpages/jammy/man5/apparmor.d.5.html) I see comment lines being allowed, but not blank ones.
