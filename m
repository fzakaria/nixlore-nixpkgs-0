From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.3 -> 16.0.4; forgejo-lts: 15.0.7 -> 15.0.8
Date: Thu, 10 Sep 2026 14:38:03 +0000
Message-ID: <561910.c5620447394@nixpkgs.nixlore.dev>
In-Reply-To: <561910@nixpkgs.nixlore.dev>
References: <561910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561910#issuecomment-5620447394
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561910 --checkout commit`
Commit: `e3fa00d1f4e31f4cb0e9b4f01a7a27689373fb73`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- forgejo
- forgejo-lts

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- forgejo
- forgejo-lts

---

forgejo-lts
<pre>2026/09/10 14:37:52 ...s/storage/storage.go:179:initRepoArchives() [I] Initialising Repository Archive storage with type: local
2026/09/10 14:37:52 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata3922414239/repo-archive
2026/09/10 14:37:52 ...s/storage/storage.go:189:initPackages() [I] Initialising Packages storage with type: local
2026/09/10 14:37:52 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata3922414239/packages
2026/09/10 14:37:52 ...s/storage/storage.go:200:initActions() [I] Initialising Actions storage with type: local
2026/09/10 14:37:52 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata3922414239/actions_log
2026/09/10 14:37:52 ...s/storage/storage.go:204:initActions() [I] Initialising ActionsArtifacts storage with type: local
2026/09/10 14:37:52 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/go-build2121299150/b001/data/actions_artifacts
2026/09/10 14:37:54 ...xer/stats/indexer.go:41:populateRepoIndexer() [I] Populating the repo stats indexer with existing repositories
2026/09/10 14:37:54 ...xer/stats/indexer.go:82:populateRepoIndexer() [E] statsQueue.Push: already in queue
2026/09/10 14:37:54 ...xer/stats/indexer.go:87:populateRepoIndexer() [I] Done (re)populating the repo stats indexer with existing repositories
--- FAIL: TestRepoStatsIndex (5.25s)
    indexer_test.go:39:
                Error Trace:    /build/source/modules/indexer/stats/indexer_test.go:39
                Error:          Received unexpected error:
                                context deadline exceeded
                Test:           TestRepoStatsIndex
FAIL
FAIL    forgejo.org/modules/indexer/stats       8.817s
FAIL</pre>

the aarch64-linux errors were context deadline exceeded, the box they were running on was a boot.binfmt aarch64-linux box so likely they'd pass on a faster box.
