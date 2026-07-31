From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Fri, 31 Jul 2026 03:33:43 +0000
Message-ID: <539100.rc3687871108@nixpkgs.nixlore.dev>
In-Reply-To: <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3687871108
X-GitHub-Login: booxter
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

Is it only on Linux? The patch you sent to upstream seems to touch common code path for all platforms, no? Is it just a matter of older Swift?
