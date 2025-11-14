From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Fri, 14 Nov 2025 00:46:24 +0000
Message-ID: <460970.rc2525372431@nixpkgs.nixlore.dev>
In-Reply-To: <460970.rc2525200051@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev> <460970.rc2525200051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#discussion_r2525372431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

![emacs-nox](https://github.com/user-attachments/assets/b485c9e3-2265-44bc-b062-1a3916e6a6b3)
![emacs-small](https://github.com/user-attachments/assets/d81d4fd6-6994-4807-9b26-161a3e16e936)

These are both the closure graphs for `emacs-small` and its closest variant `emacs-nox`

Reproduce:

- https://jade.fyi/nixcon2022/
- https://github.com/lf-/dotfiles/tree/main/programs/nix-closure-graph

Modify shebang with
```
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p coreutils nix graphviz jq
```

In the nixpkgs checkout
`./nix-closure-graph/nix-closure-graph .#emacs-small > emacs-small.svg`
`./nix-closure-graph/nix-closure-graph .#emacs-nox > emacs-nox.svg`

The NAR size alone of the emacs derivation demonstrates the potential savings. Also, as already mentioned, removal of libgccjit also reduces the size by a significant amount. On minimal systems, these savings would be significant, I don't intend for `emacs-small` to be someones main Emacs on a typical graphical desktop system where these savings wouldn't matter as much given the entire system. This also includes CI pipelines as well where saving bandwith and compute is also desired.

This is also meant for the future as well, in case Emacs gains an additional dependency (or any of its dependents) that increases the closure size for the existing variants, we can know that if it isn't a base requirement that it won't lead to an increase in `emacs-small`
