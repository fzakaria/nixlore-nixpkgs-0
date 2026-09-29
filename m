From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 01:25:50 +0000
Message-ID: <568020.rc4128681085@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.15bb162662c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128681085
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix

>  They were only ever needed to build the emacs files, but the resulting files weren't even usable

The resulting Emacs files are usable.  We have legacy support for this kind of Emacs files.  The following NixOS test passes:

```nix
let
  pkgs = import ./. { config = { }; overlays = [ ]; };
  nixosTest = pkgs.testers.runNixOSTest {
    name = "my-nixos-test";
    nodes.machine = { pkgs, ... }: {
      environment.systemPackages = [ pkgs.emacs pkgs.macaulay2 ];
    };
    testScript = ''
      machine.succeed("emacs --batch --eval=\"(require 'M2)\"")
    '';
  };
in
{
  inherit nixosTest;
}
```



Of course, the recommended way is to package Emacs files as an Emacs lisp package, like this PR does.
