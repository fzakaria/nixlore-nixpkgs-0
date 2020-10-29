From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Thu, 29 Oct 2020 22:46:34 +0000
Message-ID: <101979.c719066744@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-719066744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardeningDisable is respected by `mkDerivation`, its' a nixpkgs concept. gcc isn't aware of it.

`nix-shell -I nixpkgs=./. --pure -p stdenv.cc --run 'NIX_DEBUG=1 hardeningDisable=all cc -Wall -Werror -g -O0 ./test.c'`

is essentialily `cc -Wall -Werror -g -O0 ./test.c` if you remove all all the nix ignored env vars. And that's exactly the behavior you're getting

what you want is
```
with import <nixpkgs> { };

stdenv.mkDerivation {
  pname = "test";
  version = "0.0.1";

  src = ./.;

  hardeningDisable = [ "all" ];

  NIX_CFLAGS_COMPILE = [ "-g" "-O0" "-Wall" "-Werror" ];
  buildPhase = "cc test.c";

  installPhase = "mv a.out $out";
}
```
