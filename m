From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 18.6.4 -> 18.8.3
Date: Sat, 07 Feb 2026 07:46:16 +0000
Message-ID: <485732.c3863886572@nixpkgs.nixlore.dev>
In-Reply-To: <485732@nixpkgs.nixlore.dev>
References: <485732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485732#issuecomment-3863886572
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks wrong, blocking channels now.  https://hydra.nixos.org/build/321088476  and I can also reproduce failure locally:
```
$ nix build -f. gitaly
[...]
error: hash mismatch in fixed-output derivation '/nix/store/88aj9p94za29x40lavzhzzx7bl1k5bbs-source.drv':
         specified: sha256-7yUjXiaFwPG9o4n+IieYNTJKtzyawQFHooNrikpbiEM=
            got:    sha256-lUaXM8MwHlrAAe8C7stWte+DZeA40yEd9a0jly+Sip8=
```
which gets defined in the `gitaly/git-data.json` file.
