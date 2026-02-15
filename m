From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.13.0 -> 24.13.1
Date: Sun, 15 Feb 2026 07:25:08 +0000
Message-ID: <489097.c3903529119@nixpkgs.nixlore.dev>
In-Reply-To: <489097@nixpkgs.nixlore.dev>
References: <489097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489097#issuecomment-3903529119
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says e4e7dbe673bca03e63e6ad10def043a7ea9bf248 broke `pkgsi686Linux.nodejs-slim` in` staging` as:

```
$ nix build --no-link -f. -L pkgsi686Linux.nodejs-slim
...
nodejs-slim> applying patch /nix/store/ynszg5fbghi487cb4974m0f4fpq2f8zh-sab-test-32bit.patch
nodejs-slim> patching file test/parallel/test-internal-util-construct-sab.js
nodejs-slim> Reversed (or previously applied) patch detected!  Assume -R? [n]
nodejs-slim> Apply anyway? [n]
nodejs-slim> Skipping patch.
nodejs-slim> 1 out of 1 hunk ignored -- saving rejects to file test/parallel/test-internal-util-construct-sab.js.rej
```
