From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: clean up outputs, simplify
Date: Wed, 25 Nov 2026 21:50:22 +0000
Message-ID: <593076.rc4701278683@nixpkgs.nixlore.dev>
In-Reply-To: <593076.patch.aa374ce629a1@nixpkgs.nixlore.dev>
References: <593076@nixpkgs.nixlore.dev> <593076.patch.aa374ce629a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593076#discussion_r4701278683
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zstd/package.nix b/pkgs/by-name/zs/zstd/package.nix
> @@ -66,25 +58,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "ZSTD_BUILD_CONTRIB" buildContrib)
> +    (lib.cmakeBool "ZSTD_BUILD_SHARED" (!static))
> +    (lib.cmakeBool "ZSTD_BUILD_STATIC" enableStatic)
> +    (lib.cmakeBool "ZSTD_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "ZSTD_PROGRAMS_LINK_SHARED" (!static))
> +    (lib.cmakeBool "ZSTD_LEGACY_SUPPORT" legacySupport)
> +  ];

```suggestion
  cmakeFlags = map ({ name, value }: lib.cmakeBool name value) (
    lib.attrsToList {
      "ZSTD_BUILD_CONTRIB" = buildContrib;
      "ZSTD_BUILD_SHARED" = (!static);
      "ZSTD_BUILD_STATIC" = enableStatic;
      "ZSTD_BUILD_TESTS" = finalAttrs.finalPackage.doCheck;
      "ZSTD_PROGRAMS_LINK_SHARED" = (!static);
      "ZSTD_LEGACY_SUPPORT" = legacySupport;
    }
  );
```

Personally, I am a fan of avoiding copy and paste constructs if possible. This is purely a syntactical preference though, feel free to ignore.
