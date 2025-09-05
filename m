From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build: gnutls-3.8.10 testsuite fails on zen5
Date: Fri, 05 Sep 2025 03:01:29 +0000
Message-ID: <440279.c3256921276@nixpkgs.nixlore.dev>
In-Reply-To: <440279@nixpkgs.nixlore.dev>
References: <440279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440279#issuecomment-3256921276
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@fmbearmf](https://github.com/fmbearmf) No clue, haven't manually compiled or worked with it before. Any advice on how to reproduce this?

i'd suggest looking at the full log, see what tests failed, and figure out if it's a gnutls bug or a nix bug. if you could upload the log that would also be great.

i suspect gcc is at fault.

currently i'm trying to reproduce.

```
nix-repl> gnutlsZ5 = pkgs.gnutls.overrideAttrs (old: {
          postConfigure = (old.postConfigure or "") + ''
            export CFLAGS="$CFLAGS -march=znver5 -mtune=znver5"
          '';
          doCheck = false;
          })
```
