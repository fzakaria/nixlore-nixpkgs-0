From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Thu, 10 Sep 2026 18:27:55 +0000
Message-ID: <552047.c5623490642@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#issuecomment-5623490642
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks, @corngood :pray: both for the review and for going to the trouble of running `nixpkgs-review-gha` against this. I've rebased onto `master` and retargeted: 687bbd1.

Your `report` job failed to post, but the per-platform artefacts survived, so I've pulled the numbers out of them. They cover 1fc248b, the pre-rebase commit, whose `pkgs/development/compilers/chicken` tree is byte-identical to 687bbd1:

| System | Built | Failed | Built by |
|---|---:|---:|---|
| `x86_64-linux` | 885 | 0 | both of us |
| `aarch64-linux` | 884 | 1 | your run |
| `aarch64-darwin` | 871 | 3 | both of us |
| `x86_64-darwin` | -- | -- | job produced no result |

On the two systems we both built, the results agree package for package, which is reassuring given the machines have nothing in common.

All four failures are CHICKEN 5 eggs, none of whose sources this PR touches:

* `fusion-arrays` (Darwin) wants OpenMP, which Apple clang does not ship.
* `hypergiant` and `libyaml` (Darwin) leave symbols undefined at link time, which a Darwin bundle will not tolerate although a Linux shared object will.
* `libyaml` also fails on aarch64-linux. I have no aarch64-linux builder to rebuild it at the base, but Hydra's most recent finished build of that job is `chicken-libyaml-1.0.3` from 2026-05-20, so the current 2.0.1 has never been built there at all.

Each of the three Darwin failures fails identically at this branch's base, so this PR is not the cause; building the set across platforms is simply the first time anyone has looked.
