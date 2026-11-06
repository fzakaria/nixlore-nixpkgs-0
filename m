From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: 2.2.12 -> 2.4.0
Date: Fri, 06 Nov 2026 22:00:13 +0000
Message-ID: <583124.c6696939813@nixpkgs.nixlore.dev>
In-Reply-To: <583124@nixpkgs.nixlore.dev>
References: <583124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583124#issuecomment-6696939813
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would seem like `balls` is not compatible with `Nim` 2.4 due to changes to the memory management and will need to be marked broken or removed.

`nph` is always only compatible with one version of `nim` by design. The creator expects folks to build it using nimble so it fetches or compiles the correct version of the compiler as needed.

One workaround is to override the nim version used by `nph` doing something like this: https://github.com/daylinmorgan/nixpkgs/commit/f42aa8c87b4b59581e97bd89b4002bec93ea2941. 

```nix
let
  nimVersion = "2.2.0";
  nim-unwrapped' = nim-unwrapped.overrideAttrs {
    verison = nimVersion;
    src = fetchurl {
      url = "https://nim-lang.org/download/nim-${nimVersion}.tar.xz";
      hash = "sha256-zphChJyXYOSH7N0c2t98DyhEyvrmBUAcfHKuJXZEiTw=";
    };

    patches = lib.pipe ./nim-2_2-patches [
      builtins.readDir
      builtins.attrNames
      (map (s: ./nim-2_2-patches/${s}))
    ];
  };
  buildNimPackage' = buildNimPackage.override {
    nim =
      (nim.override {
        nim-unwrapped = nim-unwrapped';
      }).overrideAttrs
        { version = nimVersion; };
  };
```
