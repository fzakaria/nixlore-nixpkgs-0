From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: fix opendmarc build with gcc15
Date: Mon, 05 Jan 2026 14:50:55 +0000
Message-ID: <477172.rc2661768224@nixpkgs.nixlore.dev>
In-Reply-To: <477172.patch.c1e5acee37ba@nixpkgs.nixlore.dev>
References: <477172@nixpkgs.nixlore.dev> <477172.patch.c1e5acee37ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477172#discussion_r2661768224
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
> @@ -144,6 +144,7 @@ stdenv.mkDerivation rec {
>        ${lib.optionalString enableDMARC ''
>          s:^# \(SUPPORT_DMARC\)=.*:\1=yes:
>          s:^# \(LDFLAGS += -lopendmarc\):\1:
> +        s:^# \(LDFLAGS += -lopendmarc\):a CFLAGS +=-std=gcc17:

This doesn't look right to me for two reasons:
1. `s:^# \(LDFLAGS += -lopendmarc\):\1:` [above](https://github.com/NixOS/nixpkgs/pull/477172/files#diff-2ba3aaaef417ba0d7c7c352d1e434b243f9284b820dbd6e9bfecc49c2b695be1L146) will already remove the `#`, meaning that this substitution will be ineffective
2. if this substitution would take effect, it would replace the LDFLAGS-comment by something that starts with a single `a`
