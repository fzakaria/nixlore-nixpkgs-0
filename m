From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Wed, 03 Dec 2025 13:22:31 +0000
Message-ID: <450865.rc2585097868@nixpkgs.nixlore.dev>
In-Reply-To: <450865.rc2584662626@nixpkgs.nixlore.dev>
References: <450865@nixpkgs.nixlore.dev> <450865.rc2584662626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450865#discussion_r2585097868
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -87,7 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional withFIDO libfido2
>    ++ lib.optional withKerberos krb5
>    ++ lib.optional withLdns ldns
> -  ++ lib.optional withPAM pam;
> +  ++ lib.optional withPAM pam
> +  ++ lib.optional stdenv.hostPlatform.isStatic audit;

My impression when merging was that it was necessary with a newer SSH version. If this isn't true (and @booxter can confirm) may be a good idea to get rid of it.
