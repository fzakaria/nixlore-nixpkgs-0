From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromRepoOrCz no longer works due to anubis
Date: Thu, 01 Jan 2026 19:58:52 +0000
Message-ID: <476007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476007
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this from [failing tests](https://github.com/nix-community/nurl/actions/runs/20644434272/job/59280367884?pr=391) in nurl

```
$ nix build --impure --expr '(import ./. { }).fetchFromRepoOrCz { repo = "tinycc"; rev = "f6385c05308f715bdd2c06336801193a21d69b50"; hash = ""; }'
error: Cannot build '/nix/store/r9arraacs3c92n0l79jbs0qbd7vk7d1n-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bqfq4db6nwycmkdrql9igsbrayqsw3g2-source
       Last 12 log lines:
       > structuredAttrs is enabled
       >
       > trying https://repo.or.cz/tinycc.git/snapshot/f6385c05308f715bdd2c06336801193a21d69b50.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100  3826   0  3826   0     0 13001     0  --:--:-- --:--:-- --:--:-- 13013
       > unpacking source archive /build/f6385c05308f715bdd2c06336801193a21d69b50.tar.gz
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/f6385c05308f715bdd2c06336801193a21d69b50.tar.gz
       For full logs, run:
         nix log /nix/store/r9arraacs3c92n0l79jbs0qbd7vk7d1n-source.drv
```

I tried this with a few other repo.or.cz sources and they all gave similar errors. Visiting the tarball URL from firefox shows the [anubis](https://github.com/TecharoHQ/anubis) page then redirects to the tarball download correctly.

Not sure who to ping for this, the git history only shows treewide changes after it was moved out of all-packages.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476007
