From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 21:22:12 +0000
Message-ID: <568020.rc4138460064@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4138460064
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix

Emacs files, unlike vim files, are actually usable before this PR, as I said [here][1].  So this PR is a breaking change for users who use Emacs files like this:

```nix
environment.systemPackages = [ pkgs.macaulay2 pkgs.emacs ];
```

So we should add a release note for this breaking change.  Something like:

```markdown
- `macaulay2` does not install Emacs files now.
  Users should get those Emacs files from the Emacs lisp package set of your Emacs, like `emacs.pkgs.withPackages (epkgs: [ epkgs.m2 ])`.
```

[1]: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128681085
