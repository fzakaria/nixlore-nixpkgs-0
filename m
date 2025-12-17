From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prefetch-npm-deps: allow multiple lockfiles cached to a single cache
Date: Wed, 17 Dec 2025 02:25:34 +0000
Message-ID: <471535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471535
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In openvscode-server, we used to prefetch all the lockfiles from the repository into a single cacache. For [openvscode-server-1.103.1](https://github.com/NixOS/nixpkgs/blob/b9935ad3a956650fa64dbc53c211425becff7fa7/pkgs/by-name/op/openvscode-server/package.nix#L67-L75) this worked splendidly.

However, for the current update, this is breaking, because it suddenly can't find a dependency. When I looked into this, I found that `prefetch-npm-deps` [doesn't read from the cache before writing](https://github.com/NixOS/nixpkgs/blob/147e4a344c71611ec574ce52faa5550dd63ae886/pkgs/build-support/node/fetch-npm-deps/src/cacache.rs#L55-L127), ~so it can only work reliably for single runs~. **EDIT**: turns out, that assessment was inaccurate. I missed the critical detail, that the bucket files are opened in O_APPEND mode, so it should actually work. Except there is already a [race condition, even for single lockfiles](https://github.com/NixOS/nixpkgs/issues/471535#issuecomment-5092430648).

The test case for this is a bit hard to distill, because it depends on the specifics of some dependency colliding in the cacache index. However, I've distilled a case from the latest version of openvscode-server:

```sh
#!/usr/bin/env nix-shell
#!nix-shell -p gnugrep curl nodejs prefetch-npm-deps -i bash

set -eux

curl -L https://raw.githubusercontent.com/gitpod-io/openvscode-server/refs/heads/main/remote/package-lock.json 2>- > package-lock-1.json

curl -L https://raw.githubusercontent.com/gitpod-io/openvscode-server/refs/heads/main/package-lock.json 2>- > package-lock-2.json

export FORCE_GIT_DEPS=true
[ -e cache ] && rm -r cache

prefetch-npm-deps package-lock-1.json cache
npm cache --cache cache ls | grep parcel-bundler
echo "After prefetching ./remote/package-lock.json, cache has the dependency"

prefetch-npm-deps package-lock-2.json cache
npm cache --cache cache ls | grep parcel-bundler || true
echo "After prefetching ./package-lock.json, the dependency got overwritten"
```

For now, we're working around this for openvscode-server, but it would be nice for prefetch-npm-deps to allow this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471535
