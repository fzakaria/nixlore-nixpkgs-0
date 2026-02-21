From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: add darwin support
Date: Sat, 21 Feb 2026 02:32:57 +0000
Message-ID: <491588.rc2835718775@nixpkgs.nixlore.dev>
In-Reply-To: <491588.rc2835055196@nixpkgs.nixlore.dev>
References: <491588@nixpkgs.nixlore.dev> <491588.rc2835055196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491588#discussion_r2835718775
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -134,6 +140,17 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/signalapp/Signal-Desktop/issues/7667
>      substituteInPlace ts/util/version.std.ts \
>        --replace-fail 'isAdhoc(version)' 'true'
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''

We can; it seems to be working just fine on Linux.
