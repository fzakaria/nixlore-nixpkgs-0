From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Wed, 03 Dec 2025 11:03:14 +0000
Message-ID: <450865.rc2584662626@nixpkgs.nixlore.dev>
In-Reply-To: <450865.patch.192545a4d071@nixpkgs.nixlore.dev>
References: <450865@nixpkgs.nixlore.dev> <450865.patch.192545a4d071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450865#discussion_r2584662626
X-GitHub-Login: arianvp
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

It's not really clear to me why this enabled audit support in openssh but only on static builds. What does this have to do with fixing the static build?

I think it's useful that we start linking openssh against libaudit. But I don't understand what this has to do with fixing the static build given we didn't have this feature before at all
