From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmlsec: 1.3.7 -> 1.3.12, cleanup
Date: Wed, 16 Sep 2026 12:05:47 +0000
Message-ID: <560583.rc4025787702@nixpkgs.nixlore.dev>
In-Reply-To: <560583.patch.fcce7ff567e1@nixpkgs.nixlore.dev>
References: <560583@nixpkgs.nixlore.dev> <560583.patch.fcce7ff567e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560583#discussion_r4025787702
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
> @@ -1,12 +1,10 @@
> [...]
>    stdenv,
>    fetchurl,
> -  fetchpatch,
>    libxml2,
>    gnutls,
>    libxslt,
>    pkg-config,
> -  libgcrypt,

Can confirm: `checking for libgcrypt library >= 1.4.0... disabled` before this PR
Support matrix declares gcrypt only gets security support: https://github.com/lsh123/xmlsec/blob/d74ced98acb6d5eb63f633f64943b3d48f178607/SECURITY.md#13x-master

Old crypto algos and backends were disabled by default in 1.7.3, see https://github.com/lsh123/xmlsec/blob/d74ced98acb6d5eb63f633f64943b3d48f178607/docs/md/news.md?plain=1#L80
Nothing exploded back when we did that update, so nothing will explode now if we also remove the (now unused) gcrypt dep.
