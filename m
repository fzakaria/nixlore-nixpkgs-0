From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mercurial: avoid mass rebuild on update
Date: Sat, 05 Dec 2026 15:42:31 +0000
Message-ID: <597980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597980
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem: each bump of the Mercurial package causes a mass rebuild of about 9k
attributes.

Quoting @lukegb (https://github.com/NixOS/nixpkgs/pull/597308#issuecomment-7412388784):
> We should [...] try to minimize the number of rebuilds we get from updating
> Mercurial, most of which are as a result of it being a nativeCheckInput of
> pdm-backend...

Current counts per consumer:

| consumer | exclusive | reach |
|---|---|---|
| pdm-backend 2.5.0 | 8042 | 9361 |
| pytest-benchmark 5.3.1 | 184 | 1229 |
| nix-functional-tests 2.35.6 | 92 | 114 |
| versioningit 3.3.0 | 83 | 667 |
| lix 2.95.4 | 42 | 48 |
| nurl 0.4.1 | 16 | 25 |
| lix 2.96.0, 2.97.0-pre | 13, 13 | 15, 15 |
| nix-functional-tests 2.34.9 | 13 | 13 |
| ~25 others (hg extensions, apps) | 1-4 each | 1-5 each |

(exclusive: eliminated by only changing that package,
reach: all attributes depending on it.)

Most of them are indirect or due to its use in some tests (`nativeCheckInput`).
We could break the mass rebuild, perhaps by moving those tests to passthru.

Best candidate I see for the passthru tests are:
- [ ] `pdm-backend`: ~~https://github.com/NixOS/nixpkgs/pull/597989~~ https://github.com/NixOS/nixpkgs/pull/598106
- [ ] `pytest-benchmark`
- [ ] `versioningit`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597980
