From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: fix offline enqueueing
Date: Thu, 19 Feb 2026 02:49:17 +0000
Message-ID: <491938.rc2825424797@nixpkgs.nixlore.dev>
In-Reply-To: <491938.patch.89223af8fefc@nixpkgs.nixlore.dev>
References: <491938@nixpkgs.nixlore.dev> <491938.patch.89223af8fefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491938#discussion_r2825424797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
> @@ -43,11 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    patches = [
>      ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
> +    ./offline.patch
>    ];
>  
>    postPatch = ''
>      substituteInPlace mk/smtpctl/Makefile.am --replace "chgrp" "true"
>      substituteInPlace mk/smtpctl/Makefile.am --replace "chmod 2555" "chmod 0555"

```suggestion
    substituteInPlace mk/smtpctl/Makefile.am \
      --replace-fail "chgrp" "true" \
      --replace "chmod 2555" "chmod 0555"
```
