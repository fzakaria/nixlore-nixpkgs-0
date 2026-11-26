From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: 0.6.0-unstable-2026-10-29 -> 0.7.0-unstable-2026-11-17
Date: Thu, 26 Nov 2026 12:19:50 +0000
Message-ID: <593369.r6074016113@nixpkgs.nixlore.dev>
In-Reply-To: <593369@nixpkgs.nixlore.dev>
References: <593369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593369#pullrequestreview-6074016113
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested like this:

```bash
gh pr co 593369 --worktree pr-593369
nix shell --impure --expr '
    let
      pkgs = import ./. {};
    in
      (pkgs.emacsPackagesFor pkgs.emacs-pgtk).emacsWithPackages
        (epkgs: [ epkgs.majutsu ])
'
emacs --eval '(use-package majutsu)'
```

Then running `M-x majutsu` and selecting a previously initialized `jj` repo.

I see some warnings:

```
⛔ Warning (emacs): consult-customize: consult--source-bookmark is neither a command nor a source
⛔ Warning (emacs): consult-customize: consult--source-file-register is neither a command nor a source
⛔ Warning (emacs): consult-customize: consult--source-recent-file is neither a command nor a source
⛔ Warning (emacs): consult-customize: consult--source-project-recent-file is neither a command nor a source
```

But those warnings show as well when repeating the steps on the current `nixos-unstable` worktree.


Tested basic functionality, works as expected.

EDIT: Ooopsie, wrong PR number. Retesting…
EDIT 2: Updated with the correct PR number. Test results still valid.

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
