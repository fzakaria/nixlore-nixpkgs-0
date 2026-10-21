From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 21 Oct 2026 14:48:15 +0000
Message-ID: <575985.rc4338266097@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.00045e9c8eb9@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.00045e9c8eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4338266097
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix b/pkgs/development/compilers/dart/package-source-builders/media_kit/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  postPatch = ''
> +    # in git pubs, we're at the root of the repo, so we need to move into media_kit/
> +    # but in pub.dev-fetched ones, media_kit/ is already the root, so don't move
> +    pushd media_kit || true
> +      substituteInPlace lib/src/player/native/core/native_library.dart \
> +        --replace-fail 'libmpv.so' '${lib.getLib mpv-unwrapped}/lib/libmpv.so'
> +    popd || true

```suggestion
    pushd media_kit || true
    substituteInPlace lib/src/player/native/core/native_library.dart \
        --replace-fail 'libmpv.so' '${lib.getLib mpv-unwrapped}/lib/libmpv.so'
    popd || true
```
