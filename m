From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: fix eval for non-glibc systems (e.g. musl)
Date: Sun, 03 May 2026 11:00:34 +0000
Message-ID: <514825.rc3178005102@nixpkgs.nixlore.dev>
In-Reply-To: <514825.patch.cce4239d6813@nixpkgs.nixlore.dev>
References: <514825@nixpkgs.nixlore.dev> <514825.patch.cce4239d6813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514825#discussion_r3178005102
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -40,7 +40,9 @@ let
>      # Ensure that clipboard works for non-ASCII characters
>      sed -i -e '/.*SessionVariables.*/ a\
>      LANG=${config.i18n.defaultLocale}\
> -    LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive
> +    ${lib.optionalString (
> +      config.i18n.glibcLocales != null
> +    ) "LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive"}

Tested that a blank line is acceptable here?
