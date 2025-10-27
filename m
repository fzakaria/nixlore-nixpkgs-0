From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Mon, 27 Oct 2025 16:28:20 +0000
Message-ID: <455992.c3452229877@nixpkgs.nixlore.dev>
In-Reply-To: <455992@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#issuecomment-3452229877
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     # CMake Error at pcre/CMakeLists.txt:843 (GET_TARGET_PROPERTY):
>     #  The LOCATION property may not be read from target "pcretest".  Use the
>     #  target name directly with add_custom_command, or use the generator
>     #  expression $<TARGET_FILE>, as appropriate.

@GaetanLepage I'm pretty sure that's related to https://cmake.org/cmake/help/v3.0/policy/CMP0026.html

I was able to build `withStatic = true` using this:
```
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
I had a similar issue with another package a few days ago so the error was familiar to me.

Applying that I am able to build `hyperscan` and `python3Packages.hyperscan` without any errors.
