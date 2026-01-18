From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Sun, 18 Jan 2026 23:28:50 +0000
Message-ID: <481464.c3765872740@nixpkgs.nixlore.dev>
In-Reply-To: <481464@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#issuecomment-3765872740
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to evaluate `pkgsCross.armv7l-hf-multiplatform.lua5_4.pkgs.cjson`:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'lua5.4-lua-cjson-2.1.0.10-1-armv7l-unknown-linux-gnueabihf'
         whose name attribute is located at /home/doron/repos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'LUAROCKS_CONFIG' of derivation 'lua5.4-lua-cjson-2.1.0.10-1-armv7l-unknown-linux-gnueabihf'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: makeWrapper/makeShellWrapper must be in nativeBuildInputs
```
