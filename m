From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Sat, 13 Jul 2024 09:15:34 +0000
Message-ID: <101979.c2226833287@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-2226833287
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that hardening cannot be disabled via a plain environment variable also hit me just now

Note that it **technically can** with `NIX_CFLAGS_COMPILE="-U_FORTIFY_SOURCE"`:

```sh
nix-shell --pure -p stdenv.cc --run 'NIX_CFLAGS_COMPILE="-U_FORTIFY_SOURCE" cc -Wall -Werror -g -O0 ./test.c'
```
