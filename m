From: "trungfinity" <trungfinity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-26.05] borgbackup: 1.4.4 -> 1.4.5
Date: Tue, 01 Sep 2026 06:23:26 +0000
Message-ID: <558692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558692
X-GitHub-Login: trungfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #543360 to `release-26.05`.

1.4.5 is a maintenance release in the same 1.4 series as the 1.4.4 currently on this branch. It carries a security fix for CVE-2026-62268 in `borg extract` (low severity — an attacker would need repository write access, and the key and passphrase if the repository is encrypted), which seems worth having on a stable branch on its own.

It also adds `create --quick-stats`, which records archive statistics while omitting the "All archives" and repository chunk statistics that `--stats` computes. For an automated backup that records a recovery point on every run, that repository-wide scan can be the slowest part of the job, so the option can be the difference between a create that stays inside its time budget and one that doesn't.

The follow-up fix on master (998e7b4, switching to `pytest9_0CheckHook`) is intentionally not included: it was needed because master moved to pytest 9.1, whereas `release-26.05` still ships pytest 9.0.3 — which is what this package expects — so `pytestCheckHook` remains correct here.

The package builds and its test suite passes on `x86_64-linux` against this branch.

Flagging for a maintainer's judgement on whether this clears the release-acceptable bar — happy to close it if not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558692
base-commit: a8b0001afdecaf33d7f55f3f6d89c734f0e9422c
