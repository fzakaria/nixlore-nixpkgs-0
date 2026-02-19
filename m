From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: fix offline enqueueing
Date: Thu, 19 Feb 2026 02:49:56 +0000
Message-ID: <491938.rc2825425983@nixpkgs.nixlore.dev>
In-Reply-To: <491938.patch.89223af8fefc@nixpkgs.nixlore.dev>
References: <491938@nixpkgs.nixlore.dev> <491938.patch.89223af8fefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491938#discussion_r2825425983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
> @@ -43,11 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postPatch = ''
>      substituteInPlace mk/smtpctl/Makefile.am --replace "chgrp" "true"
>      substituteInPlace mk/smtpctl/Makefile.am --replace "chmod 2555" "chmod 0555"
> +    substituteInPlace mk/pathnames --replace "-DPATH_SMTPCTL=\\\"\$(sbindir)" \
> +                                             "-DPATH_SMTPCTL=\\\"${binPath}" \
> +                                   --replace "-DPATH_MAKEMAP=\\\"\$(sbindir)" \
> +                                             "-DPATH_MAKEMAP=\\\"${binPath}"
> +    substituteInPlace usr.sbin/smtpd/smtpd.c --replace "@@PATH_SENDMAIL@@" "\"${binPath}/sendmail\""

```suggestion
    substituteInPlace mk/pathnames \
      --replace-fail "-DPATH_SMTPCTL=\\\"\$(sbindir)" \
                     "-DPATH_SMTPCTL=\\\"${binPath}" \
      --replace-fail "-DPATH_MAKEMAP=\\\"\$(sbindir)" \
                     "-DPATH_MAKEMAP=\\\"${binPath}"
    substituteInPlace usr.sbin/smtpd/smtpd.c \
      --replace-fail "@@PATH_SENDMAIL@@" "\"${binPath}/sendmail\""
```
