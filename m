From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.mkTclDerivation: move TCLSH into env
Date: Wed, 18 Feb 2026 22:45:12 +0000
Message-ID: <488683.c3923598437@nixpkgs.nixlore.dev>
In-Reply-To: <488683@nixpkgs.nixlore.dev>
References: <488683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488683#issuecomment-3923598437
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says db42568b834a6315ebe17c69391ae46ceda739ce broke `expect` in `staging` as:

```
$ nix build --no-link -f. -L expect
...
expect> In file included from exp_command.c:72:
expect> exp_command.h:226:27: error: passing argument 5 of 'tclStubsPtr->tcl_CreateObjCommand' from incompatible pointer type [-Wincompatible-pointer-types]
expect>   226 | #define exp_deleteObjProc (void (*)())0
expect>       |                           ^~~~~~~~~~~~~
expect>       |                           |
expect>       |                           void (*)(void)
```
