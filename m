From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Wed, 03 Dec 2025 21:21:17 +0000
Message-ID: <450865.rc2586646081@nixpkgs.nixlore.dev>
In-Reply-To: <450865.rc2584662626@nixpkgs.nixlore.dev>
References: <450865@nixpkgs.nixlore.dev> <450865.rc2584662626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450865#discussion_r2586646081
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

It's not necessary (and I figured out what's going on). OpenSSH's libaudit support (which also requires libcap_ng to work) is a separate feature from the builtin sys/audit.h API, which OpenSSH uses by default. I don't think this should be tied to the static build either since it's extra attack surface and the static build problem was more a PAM related issue.

Drafted fix is in #467604.
