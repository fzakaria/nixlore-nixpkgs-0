From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Mon, 29 Jun 2026 22:41:32 +0000
Message-ID: <482743.c4837881101@nixpkgs.nixlore.dev>
In-Reply-To: <482743@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743#issuecomment-4837881101
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems `builtins.convertHash` exists in nix, but not in lix. i would expect exports from nixpkgs to be agnostic to the interpreter (e.g. we shouldn't export this one), or is that not the intent here?

```
$ nix-shell -p nix --run "nix-instantiate --eval --expr '(import ./. {}).lib.convertHash { hash = \"0000000000000000000000000000000000000000000000000000000000000000\"; toHashFormat = \"sri\"; hashAlgo = \"sha256\"; }'"
"sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="

$ nix-shell -p lix --run "nix-instantiate --eval --expr '(import ./. {}).lib.convertHash { hash = \"0000000000000000000000000000000000000000000000000000000000000000\"; toHashFormat = \"sri\"; hashAlgo = \"sha256\"; }'"
error:
       … while evaluating the attribute 'lib.convertHash'
         at /mnt/persist/plaintext/home/colin/ref/repos/NixOS/nixpkgs/master/lib/default.nix:114:9:
          113|         hasContext
          114|         convertHash
             |         ^
          115|         hashString

       error: attribute 'convertHash' missing
       at /mnt/persist/plaintext/home/colin/ref/repos/NixOS/nixpkgs/master/lib/default.nix:114:9:
          113|         hasContext
          114|         convertHash
             |         ^
          115|         hashString
```
