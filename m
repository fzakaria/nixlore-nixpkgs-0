From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] freebsd.{various}: init and incremental upgrade
Date: Fri, 19 Dec 2025 23:24:48 +0000
Message-ID: <468621.c3676989781@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621#issuecomment-3676989781
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where does `libbsddialog come from? It completely fails the eval (on `linux` or not):

```
$ nix build --no-link -f. freebsd.kbdmap
error:
       … while calling the 'abort' builtin
         at /home/slyfox/dev/git/nixpkgs-master/lib/customisation.nix:323:7:
          322|     else
          323|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          324|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "libbsddialog" at /home/slyfox/dev/git/nixpkgs-master/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix:4'
```
