From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: init at 6.0.0-rc.13
Date: Sun, 08 Feb 2026 22:37:36 +0000
Message-ID: <485402.c3868445181@nixpkgs.nixlore.dev>
In-Reply-To: <485402@nixpkgs.nixlore.dev>
References: <485402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402#issuecomment-3868445181
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485402`
Commit: `4fed08a424dc7768b7d9fb032806dc8f2d75a962`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- yarn-zpm

Tested it on `x86_64-linux` as well. Working fine:
```console
$ readlink ~/.cache/nixpkgs-review/pr-485402/results/yarn-zpm-x86_64-linux
/nix/store/gsz9zrmqz0qxhjqzlj6f0inhnazxirda-yarn-zpm-6.0.0-rc.13
$ cd /tmp
$ mkdir test-package
$ cd test-package
$ ~/.cache/nixpkgs-review/pr-485402/results/yarn-zpm-x86_64-linux/bin/yarn -v
6.0.0-rc.13.local
$ ~/.cache/nixpkgs-review/pr-485402/results/yarn-zpm-x86_64-linux/bin/yarn init
➤ · Yarn 6.0.0-rc.13.local
➤ ┌ Installing packages
➤ └ Completed in 2ms
➤ ┌ Linking the project
➤ └ Completed in 5ms
$ ~/.cache/nixpkgs-review/pr-485402/results/yarn-zpm-x86_64-linux/bin/yarn add express
➤ · Yarn 6.0.0-rc.13.local
➤ ┌ Installing packages
➤ │ Resolved 82 packages, fetched 68 packages (2.07 MiB)
➤ └ Completed in 284ms
➤ ┌ Linking the project
➤ └ Completed in 7ms
$ nix shell nixpkgs#nodejs --command ~/.cache/nixpkgs-review/pr-485402/results/yarn-zpm-x86_64-linux/bin/yarn node -p "require('express/package.json').version"
5.2.1
$ cat package.json 
{
  "dependencies": {
    "express": "^5.2.1"
  },
  "name": "test-package"
}
$ mv yarn.lock yarn-lock.json
$ nix shell nixpkgs#nodejs --command ~/.cache/nixpkgs-review/pr-485402/results/yarn-zpm-x86_64-linux/bin/yarn node -p "require('./yarn-lock.json').__metadata"
{ version: 9 }
$ nix shell nixpkgs#nodejs --command ~/.cache/nixpkgs-review/pr-485402/results/yarn-zpm-x86_64-linux/bin/yarn node -p "Object.keys(require('./yarn-lock.json').entries).find(i => i.includes('express'))"
express@npm:^5.2.1
```
