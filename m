From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: remove broken run-program test
Date: Sat, 25 Oct 2025 16:45:47 +0000
Message-ID: <455569.c3446893506@nixpkgs.nixlore.dev>
In-Reply-To: <455569@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569#issuecomment-3446893506
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c re your comment https://github.com/NixOS/nixpkgs/pull/453099#issuecomment-3446396024 : I can repro with SBCL locally, but e.g. not with this minimal program:
```c
#include <stdio.h>
#include <unistd.h>

int
main(int argc, char *argv[])
{
  char *eargv[] = {"env", NULL};
  char *eenv[] = {"foo=bar", NULL};
  execve("/usr/bin/env", eargv, eenv);
  return -1;
}
```
That works fine, even with the nixpkgs commit where SBCL got merged into staging (9233a4e95bc90e94904a791db778e4c65a15f747), and where the SBCL build definitely fails:
```console
$ nix-build --no-link --expr 'import (builtins.fetchTarball "https://gist.github.com/hraban/3a24019bfa633c3b3ec1d87154807c68/archive/master.tar.gz") { pkgs = (import (builtins.fetchTree "github:nixos/nixpkgs/9233a4e95bc90e94904a791db778e4c65a15f747") {}) ; }'
```
