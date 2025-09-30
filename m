From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Tue, 30 Sep 2025 17:33:56 +0000
Message-ID: <442722.c3353181829@nixpkgs.nixlore.dev>
In-Reply-To: <442722@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#issuecomment-3353181829
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message title updated!...  and I added a warning too, as I expect this floating-point thing to be a bit that'll cause future head-aches :-\

Tests, locally, are misbehaving on my end;

```bash
nix build --impure --reference-lock-file flake.lock ./pkgs/pkgs-lib/tests#formats.vim
#> path '/home/s0ands0/git/hub/NixOS/nixpkgs/wt/formats-add-vim/pkgs/pkgs-lib/tests' does not contain a 'flake.nix', searching up
#> error: expected flake output attribute 'legacyPackages.x86_64-linux.formats.vim' to be a derivation or path but found a function: «lambda vim @ /nix/store/19l8nnxqrmd4q906gq647cw77dypd97i-source/pkgs/pkgs-lib/formats.nix:1031:5»
```

...  so while I updated expectations to match current conversion behaviors, I may need to rebase (and create Git Diff churn here) to speed-up testing cycle

---

**Edit** rebase been done, after spotting your test command be different from what was in my shell-history :facepalm: 
...  but tests _do_ be passing on my device!
