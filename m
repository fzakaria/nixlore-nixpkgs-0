From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] lib.modules: yet another batch of performance improvements
Date: Tue, 10 Nov 2026 22:02:20 +0000
Message-ID: <586292.r5850169399@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292#pullrequestreview-5850169399
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Requesting changes for...

206419c - `unifyModuleSyntax` is exported as `lib.unifyModuleSyntax` / `lib.modules.unifyModuleSyntax`, and I found using GitHub code search there are callers outside nixpkgs using file key m order. Let's keep the reordered version private and export a compatibility wrapper. Also, the signature comment has the arguments reversed.

https://github.com/NixOS/nixpkgs/pull/586292/commits/c6d76a9517baeaad464c520bab2cefe0535bdf1b - This commit moves `dischargeProperties` out of `addErrorContext`, so errors from `mkIf (throw …)`, a non-bool `mkIf`, and `mkMerge [ (throw …) ]` no longer say which file the definition came from. My sense is that wrapping the whole `if value ? _type then … else [ def ]` in the single addErrorContext restores it, and the eval stats don't suffer.

rough sketch of tests
```
  # lib/tests/modules/define-enable-mkIf-throw.nix
  { lib, ... }:
  {
    config.enable = lib.mkIf (throw "oops") true;
  }

  # lib/tests/modules/define-enable-mkMerge-throw.nix
  { lib, ... }:
  {
    config.enable = lib.mkMerge [ (throw "oops") ];
  }

  # lib/tests/modules.sh, next to the define-enable-abort checks
  checkConfigError 'while evaluating definitions from `.*/define-enable-mkIf-throw.nix' config.enable ./declare-enable.nix ./define-enable-mkIf-throw.nix
  checkConfigError 'while evaluating definitions from `.*/define-enable-mkMerge-throw.nix' config.enable ./declare-enable.nix ./define-enable-mkMerge-throw.nix
```

fa09807 - Why `v.matchedOptions or [ ]`? Every branch sets `matchedOptions`, and `[ ]` would be the wrong type.

c9d510e - Let's squash this commit into cffdcee, which is where that `or [ ]` was introduced.
