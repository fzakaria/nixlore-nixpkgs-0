From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: bump elisp packages
Date: Sat, 11 Apr 2026 05:51:02 +0000
Message-ID: <508826.r4093464926@nixpkgs.nixlore.dev>
In-Reply-To: <508826@nixpkgs.nixlore.dev>
References: <508826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508826#pullrequestreview-4093464926
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’ve successfully reproduced your bump locally.
LGTM.

$ cat verify-update-from-overlay-py
#!/usr/bin/env bash

set -euo pipefail

PR_ID="$1"
OVERLAY_COMMIT="$2"

git fetch origin pull/$PR_ID/head
git checkout $(git merge-base origin/master FETCH_HEAD)
git checkout -b reproduce/pr-$PR_ID
cd pkgs/applications/editors/emacs/elisp-packages
./update-from-overlay.py --commit "$OVERLAY_COMMIT"
git diff FETCH_HEAD

$ ./verify-update-from-overlay-py 508826 dcd018dbd7b1cf0addf581f3aae39f3ca32d2a23

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
