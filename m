From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Mon, 29 Dec 2025 11:11:08 +0000
Message-ID: <473846.c3696223030@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3696223030
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @DieracDelta .

EDIT: after some more checking, the (AI generated) scripts aren't working properly, trying to fix them

-----

On my side I have been checking the generated URLs are identical thanks to a couple of little bash scripts that:

- extract the `pname` value in all the nix files modified in this PR if possible - if not, skip
- for each pname, runs `nix eval --impure --expr "with import <nixpkgs> {}; \"$pname\".src.url` and `nix eval --impure --expr "with import ./. {}; \"$pname\".src.url or null"`
- compares the results of both commands

It skipped the following:

- `octoprint-plugin`
- `libreoffice/src-collabora`
- `haskell-modules/configuration-common`
- `nginx/modules`

~~For all other packages, no difference was found. Totally expected given the changeset, but still reassuring.~~

----

EDIT2

Still lots of packages ignored by the check, but I did find one where the URL has been changed (it's using `fetchFromSourcehut`):
```
fnlfmt
  master: "https://git.sr.ht/~technomancy/fnlfmt/archive/refs/tags/0.3.2.tar.gz"
  branch:   "https://git.sr.ht/~technomancy/fnlfmt/archive/0.3.2.tar.gz"
```
Both URLs are working though, so I don't think it's a problem.

---

EDIT3

At this point I have checked all packages (containing pname) except those below, and did not find any additional URL changes.
```
- mruby-zest
- node-datachannel
- fetk
- keycloak-metrics-spi
- matrix-synapse-s3-storage-provider
- mov-cli-test
- ocis-web
- octoprint-plugin-m84motorsoff
- octoprint-plugin-abl-expert
- octoprint-plugin-bedlevelvisualizer
- poetry-plugin-poeblix
- clang-root
- threema-web
- Whitesur-icon-theme
- ykushcmd
- lomiri-mediaplayer-app
- qqc2-suru-style
- accounts-qt
- cl-notify
- synchronizer
```
