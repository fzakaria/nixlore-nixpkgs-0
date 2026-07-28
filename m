From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Tue, 28 Jul 2026 17:23:18 +0000
Message-ID: <546761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #540545

deluge 2.2.0 still imports `pkg_resources` in `pluginmanagerbase.py`, which setuptools>=82 removed. No direct `importlib.metadata` equivalent exists for this API. Adding `setuptools_80` alongside `setuptools` instead of pinning was tried, but nixpkgs' duplicate-package check rejects it.

Temporary workaround until upstream migrates (deluge-torrent/deluge#485) and cuts a new release. Tested: `deluged`/`deluge-gtk` start without the error; only one `setuptools` version in the closure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546761
base-commit: 1a8051aaab50851a3372ce941aa6b9f4302e6d23
