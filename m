From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: 4.79.7 -> 4.81.1
Date: Sat, 04 Oct 2025 04:33:48 +0000
Message-ID: <448346.r3301557934@nixpkgs.nixlore.dev>
In-Reply-To: <448346@nixpkgs.nixlore.dev>
References: <448346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448346#pullrequestreview-3301557934
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works, tested on `aarch64-darwin`:
```console
$ xcode-select -p
/nix/store/f321s6jn4dz7nvkxf6rmigg5lgr8bnv1-Xcode.app/Contents/Developer
$ ~/.cache/nixpkgs-review/pr-448346/results/tuist-aarch64-darwin/bin/tuist version
4.81.1
$ cd /tmp
$ mkdir TuistTest
$ cat >TuistTest/Project.swift <<EOF
import ProjectDescription
let project = Project(name: "Test", targets: [])
EOF
$ cd TuistTest/
$ git init
Initialized empty Git repository in /private/tmp/TuistTest/.git/
$ ~/.cache/nixpkgs-review/pr-448346/results/tuist-aarch64-darwin/bin/tuist generate --no-open
Loading and constructing the graph
It might take a while if the cache is empty
Using cache binaries for the following targets: 
Generating workspace Test.xcworkspace
Generating project Test
Total time taken: 1.825s


✔ Success 
  Project generated. 
$ ls -1a
.
..
.git
Project.swift
Test.xcodeproj
Test.xcworkspace
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448346`
Commit: `5977f1202eccfbd62efe64d50c818f3c20b8ee9f`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- tuist

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
