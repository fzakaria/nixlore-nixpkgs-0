From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tree-sitter:_0.25.10_=E2=86=92_0.26.3?=
Date: Tue, 17 Feb 2026 07:05:19 +0000
Message-ID: <482787.c3912727209@nixpkgs.nixlore.dev>
In-Reply-To: <482787@nixpkgs.nixlore.dev>
References: <482787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482787#issuecomment-3912727209
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 60bdfa51c88917667f4b564f9e76b4263dc71346 broke `neovim` in` staging` as:

```
$ nix build --no-link -f. neovim
...
/build/source/src/nvim/lua/treesitter.c: In function 'parser_parse':
/build/source/src/nvim/lua/treesitter.c:541:9: error: implicit declaration of function 'ts_parser_timeout_micros' [-Wimplicit-function-declaration]
  541 |     if (ts_parser_timeout_micros(p) == 0) {
      |         ^~~~~~~~~~~~~~~~~~~~~~~~
```
