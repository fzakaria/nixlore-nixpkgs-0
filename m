From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 20 Jul 2026 14:37:45 +0000
Message-ID: <539100.rc3615102858@nixpkgs.nixlore.dev>
In-Reply-To: <539100.rc3611874109@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.rc3611874109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3615102858
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -36,16 +36,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ${lib.optionalString (lib.versionAtLeast swift.version "6") ''
> +        echo "age-plugin-se still applies patch-package-swift-legacy; remove or revisit this patch now that nixpkgs Swift is 6+."
> +        exit 1
> +      ''}
> +      make patch-package-swift-legacy
>        ln -s ${swift-crypto} swift-crypto
>        substituteInPlace Package.swift --replace-fail 'url: "https://github.com/apple/swift-crypto.git"' 'path: "./swift-crypto"), //'
> +      substituteInPlace Sources/Plugin.swift --replace-fail 'let createdAt = now.ISO8601Format()' 'let createdAt = ISO8601DateFormatter().string(from: now)'

Good point. I opened an [upstream portability request](https://github.com/remko/age-plugin-se/issues/20). It asks upstream to retain `Date.ISO8601Format()` for its supported Swift 6.2 environment while adding a compile-time `ISO8601DateFormatter` fallback for Swift 5.9/5.10.

Until that change is accepted, merged, and included in an upstream release, I propose keeping the current downstream substitution so the package continues to build on Linux with nixpkgs's Swift 5.10.1. I will document the compatibility reason next to the substitution and link the upstream request.

Once an upstream release contains the fallback, the substitution can be removed during the corresponding package update. If upstream declines the portability request, the downstream compatibility change can remain until nixpkgs moves to Swift 6 under [#343210](https://github.com/NixOS/nixpkgs/issues/343210); the existing Swift 6+ guard will force the package definition to be revisited then.

AI disclosure: prepared with assistance from OpenAI Codex (GPT-5).
