From: "gmvar" <gmvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rust-script: add acuteaangle to maintainers, add missing dependency, refactor
Date: Mon, 22 Dec 2025 19:22:06 +0000
Message-ID: <469442.c3683813249@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442#issuecomment-3683813249
X-GitHub-Login: gmvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, using that command I also see `3` as the output. Maybe there is something wrong with my overlay?
```nix
(final: prev: {
  rust-script-fixed = final.callPackage "${
    prev.fetchFromGitHub {
      owner = "acuteaangle";
      repo = "nixpkgs";
      rev = "0b0a7f4b6bb97788c8e4d8ec42973b5bd73d4afb";
      sha256 = "sha256-KYxjSy51yob1d/qIq+JgUYXiaxhf9gUkdEB4+Z4JaOE=";
    }
  }/pkgs/by-name/ru/rust-script/package.nix" { };
})
```

Another thing I noticed is that after running your command with the nix-shell, if I run `rust-script --force --expr '1+2'` it again outputs `3`. If I do it again but this time run `rust-script --clear-cache` before, I see my original error.

```shell
$ rust-script --clear-cache
rust-script cache cleared.

$ nix-shell --pure -I 'nixpkgs=https://github.com/NixOS/nixpkgs/archive/0b0a7f4b6bb97788c8e4d8ec42973b5bd73d4afb.tar.gz' -p rust-script --run "rust-script --force --expr '1+2'"
3

$ rust-script --force --expr '1+2'
3

$ rust-script --clear-cache
rust-script cache cleared.

$ rust-script --force --expr '1+2'
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: could not compile `expr_8d79933ce6c2dbf1c16a1c75` (bin "expr_8d79933ce6c2dbf1c16a1c75") due to 1 previous error
error: Could not execute cargo
```
