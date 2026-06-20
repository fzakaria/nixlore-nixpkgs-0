From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_26
Date: Sat, 20 Jun 2026 21:54:11 +0000
Message-ID: <533619.c4760095056@nixpkgs.nixlore.dev>
In-Reply-To: <533619@nixpkgs.nixlore.dev>
References: <533619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533619#issuecomment-4760095056
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
../../src/node_http_parser.cc:28:10: fatal error: 'llhttp.h' file not found
   28 | #include "llhttp.h"
      |          ^~~~~~~~~~
1 error generated.
```

Weird that I don't see the error locally, I tried with the following:

```console
$ git reset 670e747abbe7c31b18052a9bd34f79168b9a5311 --hard
HEAD is now at 670e747abbe7 [Backport release-26.05] skim: 4.0.0 → 4.7.0 (#533129)
$ nix-build -A pkgs.nodejs_26.passthru.tests -j16
/nix/store/m334cwzcrfv9lrhah1c7vh6mn5xc35i6-nodejs-slim-26.3.1-test-version
```
