From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.13.0 -> 4.14.1
Date: Sat, 25 Apr 2026 05:23:23 +0000
Message-ID: <512685.r4175125870@nixpkgs.nixlore.dev>
In-Reply-To: <512685@nixpkgs.nixlore.dev>
References: <512685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512685#pullrequestreview-4175125870
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge

All good. Tested on `aarch64-darwin` with following commands:

```console
$ cd /tmp
$ nix build github:r-nix build github:r-ryantm/nixpkgs/4ed16aacb358b22ec9e21cec2b48ef5a90fe800a#yarn-berry
$ readlink -f result
/nix/store/fg45v22ljsg3f69pd1a8z95z7lfc07vz-yarn-berry-4.14.1
$ mkdir test-package
$ cd test-package
$ ../result/bin/yarn -v
4.14.1
$ ../result/bin/yarn init
➤ YN0000: · Yarn 4.14.1
➤ YN0000: ┌ Resolution step
➤ YN0000: └ Completed
➤ YN0000: ┌ Fetch step
➤ YN0000: └ Completed
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed
➤ YN0000: · Done in 0s 27ms
$ ../result/bin/yarn add express
➤ YN0000: · Yarn 4.14.1
➤ YN0000: ┌ Resolution step
➤ YN0085: │ + express@npm:5.2.1, accepts@npm:2.0.0, async-function@npm:1.0.0, and 65 more.
➤ YN0000: └ Completed in 0s 828ms
➤ YN0000: ┌ Fetch step
➤ YN0013: │ 18 packages were added to the project (+ 1.06 MiB).
➤ YN0000: └ Completed
➤ YN0000: ┌ Link step
➤ YN0000: └ Completed
➤ YN0000: · Done in 1s 26ms
$ ../result/bin/yarn node -p "require('express/package.json').version"
5.2.1
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
