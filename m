From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 16:28:03 +0000
Message-ID: <573955.c6219978935@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6219978935
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot that I wrote the `hello-world` test _in_ Nixpkgs earlier this year too…
```nix
{ system ? builtins.currentSystem }:

let
  nixpkgs = builtins.fetchTarball {
    url = "https://github.com/spacefrogg/nixpkgs/archive/refs/heads/factor-pcre.tar.gz";
    # Bump if needed!
    sha256 = "sha256:1hf0yifrz6681506hblzzllvc52iy6yia06wka43wkjkqrkshhh0";
  };

  pkgs = import nixpkgs {
    inherit system;
    config.allowUnsupportedSystem = true;
    overlays = [
      (final: prev: {
        factorPackages = prev.factorPackages.override {
          factor-unwrapped = prev.factorPackages.factor-unwrapped.overrideAttrs (old: {
            meta = (old.meta or { }) // {
              platforms = (old.meta.platforms or [ ]) ++ [ "aarch64-linux" "aarch64-darwin" ];
            };
          });
        };
      })
    ];
  };
in
pkgs.lib.warnIf 
  (!builtins.elem system [ "aarch64-darwin" "aarch64-linux" ])
  "This script is *supposed* to be for testing “aarch64-darwin” or “aarch64-linux”, but this system is “${system}”"
  pkgs.factorPackages.factor-no-gui.tests.hello-world
```
```console
$ nix-build --builders "" factor-aarch64.nix
… SOME TESTS …
Unit Test: {
    {
        1
        {
            "value:-42:1.250:-1234567890123"
            "value:-42:1.250:-1234567890123"
            "value"
        }
    }
    [
        [
            [
                2 load-locals
                -1 get-local 0 get-local sqlite3_vmprintf
                owned-text -1 get-local 0 get-local
                sqlite3_vmprintf
                owned-text 0 get-local c-string va-arg 3array
                formatted set-global 1 2 drop-locals
            ] sqlite-format-list
            [ va_call_format_list ] with-callback formatted get
        ] compile-call
    ]
}
Cannot resolve C library function
Library: DLL" libsqlite3.so.0"
Symbol: sqlite3_vmprintf
DlError: libsqlite3.so.0: cannot open shared object file: No such file or directory
You have triggered a bug in Factor. Please report.
critical_error: The die word was called by the library.: 0
Starting low level debugger...
Basic commands:
  q ^D             -- quit Factor
  c                -- continue executing Factor - NOT SAFE
  t                -- throw exception in Factor - NOT SAFE
  .s .r .c         -- print data, retain, call stacks
  help             -- full help, including advanced commands

> ==== DATA STACK:
#<alien 0x7ff75faf78>
B{ 32 174 143 247 127 0 0 0 176 173 143 247 127 0 0 0... }
{ 64199 9 B{ 115 113 108 105 116 101 51 95 118 109 112 114 105 110 116 102... } #<dll @ 0x7fd6c84f1d> }
==== RETAIN STACK:
6
==== CALL STACK:

frame: 0x7fe044df10 size 16
executing: kernel:die
scan: 1
word/quot addr: 7fc873573c
word/quot xt: 7fe2cb74f0
return address: 7fe2cb7510

frame: 0x7fe044df20 size 16
executing: [ ui:ui-running? [ kernel:dup ui.debugger:error-alert ] [ kernel:dup debugger:print-error io:flush ] kernel:if kernel:die continuations:rethrow ]
scan: 4
word/quot addr: 7fcc1f8e54
word/quot xt: 7fe461f150
return address: 7fe461f190

frame: 0x7fe044df30 size 16
executing: continuations:rethrow
scan: -1
word/quot addr: 7fc7b5414c
word/quot xt: 7fe42239f0
return address: 7fe4223c2c

frame: 0x7fe044df40 size 160
executing: ( callback )
scan: -1
word/quot addr: 7fd7061e8c
word/quot xt: 7fe462fce0
return address: 7fe46304ac
```
Will try again with `pkgs.factor-lang.tests.hello-world`
