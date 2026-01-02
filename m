From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-dkimsign: fix libexec path inconsistency
Date: Fri, 02 Jan 2026 13:06:24 +0000
Message-ID: <476203.rc2657688527@nixpkgs.nixlore.dev>
In-Reply-To: <476203.patch.6227dce9766f@nixpkgs.nixlore.dev>
References: <476203@nixpkgs.nixlore.dev> <476203.patch.6227dce9766f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476203#discussion_r2657688527
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix b/pkgs/by-name/op/opensmtpd-filter-dkimsign/package.nix
> @@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
>      "HAVE_ED25519=1"
>      "DESTDIR=$(out)"
>      "LOCALBASE="
> +    "BINDIR=/libexec/smtpd/"

This makes sense to me. The package installs to `/libexec/opensmtpd`, but OpenSMTPD expects it to be `/libexec/smtpd`.
