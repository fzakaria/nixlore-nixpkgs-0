From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.autodocsumm
Date: Sun, 01 Mar 2026 21:12:25 +0000
Message-ID: <493540.c3981037064@nixpkgs.nixlore.dev>
In-Reply-To: <493540@nixpkgs.nixlore.dev>
References: <493540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493540#issuecomment-3981037064
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I'm aware of this failure and sorry it took me a while to provide a solution. The solution I came up with now, is to disable man page generation for beets, and mark autodocsumm as broken:

- https://github.com/NixOS/nixpkgs/pull/495609 (merging it will close this issue).

As for a workaround, that Claude code suggestion is super ugly, and this overlay is much more correct (works on current `master`):

```sh
nix build --impure --expr '
  with import ./. { };
  let
    python = python3.override {
      packageOverrides = self: super: {
        # This line can be removed after https://github.com/NixOS/nixpkgs/pull/488256 is merged
        pyrate-limiter = super.pyrate-limiter_2;
        beets = (super.beets.override {
          # Setting all of these to `null` effectively removes them from the inputs.
          sphinxHook = null;
          sphinx-design = null;
          sphinx-copybutton = null;
          sphinx-toolbox = null;
          pydata-sphinx-theme = null;
        }).overrideAttrs (prevAttrs: {
          outputs = [ "out" ];
        });
      };
    };
  in
    python.pkgs.beets
'
```
