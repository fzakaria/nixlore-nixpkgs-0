From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 03 Aug 2026 13:59:23 +0000
Message-ID: <539100.rc3704573610@nixpkgs.nixlore.dev>
In-Reply-To: <539100.rc3687871108@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.rc3687871108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3704573610
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -36,16 +36,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ${lib.optionalString (lib.versionAtLeast swift.version "6") ''
> +        echo "age-plugin-se still applies patch-package-swift-legacy; remove or revisit this patch now that nixpkgs Swift is 6+."
> +        exit 1
> +      ''}
> +      make patch-package-swift-legacy
>        ln -s ${swift-crypto} swift-crypto
>        substituteInPlace Package.swift --replace-fail 'url: "https://github.com/apple/swift-crypto.git"' 'path: "./swift-crypto"), //'
> +      # Swift 5.10.1's corelibs Foundation does not provide Date.ISO8601Format() on Linux.

yea it's all platforms afaik. updated commented
