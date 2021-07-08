From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Thu, 08 Jul 2021 01:55:02 +0000
Message-ID: <101979.c876057292@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-876057292
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that hardening cannot be disabled via a plain environment variable also hit me just now:

I wanted to check in a `nix-shell` if / how a [`-static-pie`](https://github.com/NixOS/nixpkgs/pull/123989) compilation fails if you forget to add `-fPIE`. It should fail with `recompile with -fPIE`.

But it doesn't fail as expected, because `-fPIC` is unconditionally added by the hardening. Because I'm in `nix-shell` and not `mkDerivation`, I cannot turn it off.

So compilation "just works" incorrectly and I have no way to disable it from direclty inside the shell.

I use this workaround currenlty (modified from https://github.com/NixOS/nixpkgs/pull/123989#issuecomment-846380692), crafting a custom shell `shell.nix` that has `hardeningDisable` on:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  nativeBuildInputs = [
    bashInteractive
  ];
  buildInputs = [
    glibc
    glibc.static
  ];
  hardeningDisable = ["all"];
}
```
Then I run `nix-shell shell.nix`. Inside, I can verify that hardening is disabled:
```
$ NIX_DEBUG=1 gcc --version
HARDENING: disabled flags: fortify stackprotector strictoverflow format pic pie
```
---

(For those interested: `-fPIC` seems to have a similar effect as `-fPIE`, and is "even a bit more position independent" at the cost of being somewhat slower due to the calls being indirect vs direct, see https://stackoverflow.com/questions/47695390/why-i-cannot-compile-with-fpie-but-can-with-fpic/47696436#47696436.)
