From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.45.0 -> 0.47.0
Date: Tue, 28 Jul 2026 13:36:17 +0000
Message-ID: <546637.r4797814773@nixpkgs.nixlore.dev>
In-Reply-To: <546637@nixpkgs.nixlore.dev>
References: <546637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546637#pullrequestreview-4797814773
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Tested locally on NixOS `x86_64`, using this[^1]:

```bash
nix shell --impure --expr '
  let
    pkgs = import ./. {};
  in
    (pkgs.emacsPackagesFor pkgs.emacs31-pgtk).emacsWithPackages
      (epkgs: [ epkgs.ghostel ])
'
```
launching the wrapped `emacs`, and running `M-x ghostel`.

[^1]: on a worktree based on `nixos-unstable`, cherry-picking this PR’s commit on top.

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
