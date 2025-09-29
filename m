From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.9.4 -> 4.10.3
Date: Mon, 29 Sep 2025 07:08:24 +0000
Message-ID: <445914.c3345346054@nixpkgs.nixlore.dev>
In-Reply-To: <445914@nixpkgs.nixlore.dev>
References: <445914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445914#issuecomment-3345346054
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

All good. Tested on `aarch64-darwin` with following commands:

```console
$ cd /tmp
$ nix build github:r-ryantm/nixpkgs/1ed546186c76ec7a40c461b58dd4012fadfc006b#yarn-berry
$ readlink -f result
/nix/store/vhvp1vji9gdvzc5bcmh44v2371jz73x9-yarn-berry-4.10.3
$ mkdir test-package
$ cd test-package
$ ../result/bin/yarn -v
4.10.3
$ ../result/bin/yarn init
➤ YN0000: · Yarn 4.10.3
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed
➤ YN0000: · Done in 0s 31ms
$ ../result/bin/yarn add express
➤ YN0000: · Yarn 4.10.3
➤ YN0000: ┌ Resolution step
➤ YN0085: │ + express@npm:5.1.0, accepts@npm:2.0.0, body-parser@npm:2.2.0, bytes@npm:3.1.2, and 64 more.
➤ YN0000: └ Completed in 0s 798ms
➤ YN0000: ┌ Fetch step
➤ YN0013: │ 5 packages were added to the project (+ 478.58 KiB).
➤ YN0000: └ Completed
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed
➤ YN0000: · Done in 1s 23ms
$ ../result/bin/yarn node -p "require('express/package.json').version"
5.1.0
```
