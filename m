From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: inject nixosVersionSuffix instead of writing .version-suffix
Date: Mon, 07 Dec 2026 20:36:10 +0000
Message-ID: <580966.c7495363635@nixpkgs.nixlore.dev>
In-Reply-To: <580966@nixpkgs.nixlore.dev>
References: <580966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580966#issuecomment-7495363635
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not so sure about this. With `--argstr`, the version would now depend on how the configuration is evaluated, so the same configuration could produce different toplevels (`build` notably can be different from the others).

Could we not set this in `nixos/modules/misc/version.nix` instead, using the git revision that `lib` already reads?

```nix
default =
  let
    suffix = trivial.versionSuffix;
    rev = trivial.revisionWithDefault null;
  in
  if (suffix == "pre-git" || lib.hasPrefix ".git." suffix) && rev != null then
    ".git.${lib.substring 0 12 rev}"
  else
    suffix;
```

Then `nixos-rebuild` doesn't need to handle this at all and we guarantee that we don't run untrusted code. We'd only lose the `M` for dirty trees, but that was already not working very well, it missed edits to both untracked and already staged files. I think that people who want the revision to be reliable should just make sure to run `nixos-rebuild` from a clean worktree.
