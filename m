From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim_lk: SIGSEGV: Illegal storage access on darwin using nim 2.2.8.
Date: Wed, 01 Apr 2026 14:46:21 +0000
Message-ID: <505700.c4170618845@nixpkgs.nixlore.dev>
In-Reply-To: <505700@nixpkgs.nixlore.dev>
References: <505700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505700#issuecomment-4170618845
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I don't have an arm mac to test this so if you could provide me with more information I can try to help. Based on the stack I think the issues is in the dynamic loading of `ssl`. Is `libssl.43.dylib` not from nixos?

```
  * frame #0: 0x00000002809008c8 libssl.43.dylib`tls1_cleanup_key_block + 24
    frame #1: 0x00000002808e6fb0 libssl.43.dylib`ssl3_clear + 32
    frame #2: 0x0000000280902a98 libssl.43.dylib`tls1_clear + 24
    frame #3: 0x0000000100309fdc libssl.3.dylib`SSL_CTX_new_ex + 204
```

Does `nim_lk` compile and **run** without error on `master`.

`nix run "github:nixos/nixpkgs/master#nim_lk" $(nix build "github:nixos/nixpkgs/master#nph.src" --print-out-paths)`

Do the following commands compile and run for you:

```
nix-shell \
  --expr 'with import (fetchTarball "https://github.com/nixos/nixpkgs/archive/master.tar.gz") {}; mkShell { buildInputs = [ nim openssl ]; }' \
  --pure \
  --command 'nim r -d:ssl --eval:"import std/httpclient;assert newHttpClient().getContent(\"https://google.com\").len > 0"'
```

```
nix-shell \
  --expr 'with import (fetchTarball "https://github.com/Eveeifyeve/nixpkgs/archive/nim-refractor-1.tar.gz") {}; mkShell { buildInputs = [ nim openssl ]; }' \
  --pure \
  --command 'nim r -d:ssl --eval:"import std/httpclient;assert newHttpClient().getContent(\"https://google.com\").len > 0"'
```

Is this related to skipping the wrapper args on arm macos? (i don't know why this was added in the first place...)
Without the wrapper args it it's not getting the dynlib patch changes paths because it's not getting `define:nixbuild` from the config file that is set by NIX_CONFIG_PATH

https://github.com/Eveeifyeve/nixpkgs/blob/965ee7621c21fb172685cf40002e828edf42d74c/pkgs/by-name/ni/nim/package.nix#L89-L105
