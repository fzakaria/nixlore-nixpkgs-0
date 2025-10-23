From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.12 -> LTS 24.16
Date: Thu, 23 Oct 2025 22:24:42 +0000
Message-ID: <452254.c3439475058@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254#issuecomment-3439475058
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have a lot of the following eval errors on the branch right now:

`git bisect` landed on the single commit from https://github.com/NixOS/nixpkgs/pull/366593.
Reverting it indeed fixes eval again, and builds/executables seem to work as well.

A quick glance at `--show-trace` suggests we have this chain
  ghcjs -> emscripten -> closure-compiler -> openjdk -> python -> openssl

culminating at

https://github.com/NixOS/nixpkgs/blob/be6d38e0740004012d82791b907112f2564bd926/pkgs/development/libraries/openssl/default.nix#L118

which then throws.

I guess it makes sense we don't have a C compiler on ghcjs 'platform', but why is this chain getting evaluated as ghcjs anyway?
