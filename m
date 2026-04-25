From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: bump elisp packages
Date: Sat, 25 Apr 2026 14:16:03 +0000
Message-ID: <513308.r4175669462@nixpkgs.nixlore.dev>
In-Reply-To: <513308@nixpkgs.nixlore.dev>
References: <513308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513308#pullrequestreview-4175669462
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes reproduced locally with this script:

```
$ cat verify-update-from-overlay-py 
#!/usr/bin/env bash

set -euo pipefail

PR_ID="$1"
OVERLAY_COMMIT="$2"

git fetch origin pull/$PR_ID/head
git checkout $(git merge-base origin/master FETCH_HEAD)
git checkout -b reproduce/pr-$PR_ID
# @ pkgs/applications/editors/emacs/elisp-packages
./update-from-overlay.py --commit "$OVERLAY_COMMIT"
git diff FETCH_HEAD
```

`$ verify-update-from-overlay-py 513308 bbb5148fa2579456dc7da3741e9d8543ce7d3ef1`

Reviewed-by: panchoh <panchoh@users.noreply.github.com>
