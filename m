From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue: test improvements
Date: Sat, 09 May 2026 21:56:07 +0000
Message-ID: <517565.c4413759976@nixpkgs.nixlore.dev>
In-Reply-To: <517565@nixpkgs.nixlore.dev>
References: <517565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517565#issuecomment-4413759976
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `cue.tests` now fails to eval in `master` as:

```
$ nix-instantiate -A cue.tests
error:
       … while evaluating the attribute 'validation'
         at pkgs/by-name/cu/cue/package.nix:51:9:
           50|       tests = {
           51|         validation = tests.cue-validation.override {
             |         ^
           52|           callPackage = (path: attrs: callPackage path (attrs // { inherit writeCueValidator; }));

       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/by-name/cu/cue/package.nix:51:22:
           50|       tests = {
           51|         validation = tests.cue-validation.override {
             |                      ^
           52|           callPackage = (path: attrs: callPackage path (attrs // { inherit writeCueValidator; }));

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'callPackage'
       at pkgs/test/default.nix:1:1:
            1| { pkgs }:
             | ^
            2| let
```
