From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2026-03-25
Date: Wed, 25 Mar 2026 18:44:57 +0000
Message-ID: <503412.c4128929672@nixpkgs.nixlore.dev>
In-Reply-To: <503412@nixpkgs.nixlore.dev>
References: <503412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503412#issuecomment-4128929672
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think #481511 might have broken `vusted` when I was doing a `build all` of the package set.
>
> ```shell
> error: Cannot build '/nix/store/yn1xdxxsnqjs240v9xrp8g8haxhyf1bc-lua5.2-vusted-2.5.3-1.drv'.
>        Reason: builder failed with exit code 1.
>        Output paths:
>          /nix/store/3h8szlaf99yjnnrppzkz6g8qsi3cz1y7-lua5.2-vusted-2.5.3-1
>        Last 22 log lines:
>        > structuredAttrs is enabled
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/ypnq4if81idzrv5dybvfn1ififnyylqh-source
>        > source root is source
>        > Running phase: patchPhase
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: configurePhase
>        > Running phase: buildPhase
>        > Running phase: installPhase
>        >
>        >
>        > vusted 2.5.3-1 depends on luasystem >= 0.4.5 (0.7.0-1 installed: success)
>        > vusted 2.5.3-1 depends on busted >= 2.2.0 (2.3.0-1 installed: success)
>        > No existing manifest. Attempting to rebuild...
>        > vusted 2.5.3-1 is now installed in /nix/store/3h8szlaf99yjnnrppzkz6g8qsi3cz1y7-lua5.2-vusted-2.5.3-1 (license: MIT <http://opensource.org/licenses/MIT>)
>        >
>        > Running phase: fixupPhase
>        > shrinking RPATHs of ELF executables and libraries in /nix/store/3h8szlaf99yjnnrppzkz6g8qsi3cz1y7-lua5.2-vusted-2.5.3-1
>        > checking for references to /build/ in /nix/store/3h8szlaf99yjnnrppzkz6g8qsi3cz1y7-lua5.2-vusted-2.5.3-1...
>        > patching script interpreter paths in /nix/store/3h8szlaf99yjnnrppzkz6g8qsi3cz1y7-lua5.2-vusted-2.5.3-1
>        > stripping (with command strip and flags -S -p) in  /nix/store/3h8szlaf99yjnnrppzkz6g8qsi3cz1y7-lua5.2-vusted-2.5.3-1/bin
>        > substituteStream() in derivation lua5.2-vusted-2.5.3-1: ERROR: pattern /nix/store/y7l215m0s8rgm27szbzrb618k2794xbw-lua-5.2.4 doesn't match anything in file '/nix/store/3h8szlaf99yjnnrppzkz6g8qsi3cz1y7-lua5.2-vusted-2.5.3-1/bin/vusted'
>        For full logs, run:
>          nix log /nix/store/yn1xdxxsnqjs240v9xrp8g8haxhyf1bc-lua5.2-vusted-2.5.3-1.drv
> ```
Hmm, I'm getting the same error when building `busted` after updating the `flake.lock` in one of my repos.
