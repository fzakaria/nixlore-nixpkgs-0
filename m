From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Mon, 27 Oct 2025 16:33:54 +0000
Message-ID: <455992.rc2466333240@nixpkgs.nixlore.dev>
In-Reply-To: <455992.patch.5e6d48156f1d@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev> <455992.patch.5e6d48156f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#discussion_r2466333240
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperscan/package.nix b/pkgs/by-name/hy/hyperscan/package.nix
> @@ -38,32 +60,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://github.com/NixOS/nixpkgs/issues/445447
> +    + ''
> +      substituteInPlace pcre/CMakeLists.txt \
> +        --replace-fail \
> +          "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.5)" \
> +          "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)" \
> +    ''
> +  );

```suggestion
  preConfigure = lib.optionalString withStatic (
    ''
      mkdir -p pcre
      tar xvf ${pcre.src} --strip-components 1 -C pcre
    ''
    # CMake 4 dropped support of versions lower than 3.5,
    # versions lower than 3.10 are deprecated.
    # https://github.com/NixOS/nixpkgs/issues/445447
    + ''
      substituteInPlace pcre/CMakeLists.txt \
        --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.5)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)" \
        --replace-fail "CMAKE_POLICY(SET CMP0026 OLD)" "CMAKE_POLICY(SET CMP0026 NEW)" \
        --replace-fail "GET_TARGET_PROPERTY(PCRETEST_EXE pcretest DEBUG_LOCATION)" "set(PCRETEST_EXE $<TARGET_FILE:pcretest>)"
    ''
  );
```
