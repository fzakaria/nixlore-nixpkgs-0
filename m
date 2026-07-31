From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Fri, 31 Jul 2026 03:49:43 +0000
Message-ID: <539100.rc3687919535@nixpkgs.nixlore.dev>
In-Reply-To: <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev> <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100#discussion_r3687919535
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -36,16 +36,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ''}
> +      make patch-package-swift-legacy
>        ln -s ${swift-crypto} swift-crypto
>        substituteInPlace Package.swift --replace-fail 'url: "https://github.com/apple/swift-crypto.git"' 'path: "./swift-crypto"), //'
> +      # Swift 5.10.1's corelibs Foundation does not provide Date.ISO8601Format() on Linux.
> +      # Remove this substitution once the upstream fallback is released:
> +      # https://github.com/remko/age-plugin-se/issues/20
> +      substituteInPlace Sources/Plugin.swift --replace-fail 'let createdAt = now.ISO8601Format()' 'let createdAt = ISO8601DateFormatter().string(from: now)'

Also a minor style suggestion: wrap long lines, e.g.:

```
substituteInPlace Sources/Plugin.swift --replace-fail \
  'let createdAt = now.ISO8601Format()' \
  'let createdAt = ISO8601DateFormatter().string(from: now)'
```
