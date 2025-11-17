From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cowsay: cowthink prints speech bubbles instead of thought bubbles because argv[0] is not "cowthink"
Date: Mon, 17 Nov 2025 20:44:26 +0000
Message-ID: <462638.c3543759300@nixpkgs.nixlore.dev>
In-Reply-To: <462638@nixpkgs.nixlore.dev>
References: <462638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462638#issuecomment-3543759300
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct about `cowsay` using `$0` to disambiguate behaviour (see: https://github.com/cowsay-org/cowsay/blob/6dccdc6a6588fa30ccd0aad6bac6987c57ee630a/bin/cowsay#L255).

It seems that despite our wrappers using `exec -a` to set the zeroth argument, `perl` doesn't respect that and instead uses the path to `.cowsay-wrapped` as the `$0`'th arg, effectively making the cmdline part irrelevant.

I suspect that is due to the indirection introduced by using a wrapper, as it seems having a symlink to the perl file directly works just fine. Haven't really worked with perl all that much but it really seems weird that it doesn't respect `$0` set this way...

Reproduction steps for a test case:
Stub file for `.cowsay-wrapped`:
```perl
#!/usr/bin/env perl

print("$0\n");
```
Stub file for `cowthink`:
```bash
#!/usr/bin/env bash

exec -a "cowthink" "$PWD/.cowsay-wrapped" "$@"
```
Testing in the terminal:
```console
$ chmod +x .cowsay-wrapped cowthink
$ ./cowthink
/tmp/test/.cowsay-wrapped
```
