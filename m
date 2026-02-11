From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20250703 -> 2025.20260202
Date: Wed, 11 Feb 2026 08:19:03 +0000
Message-ID: <479358.c3882971115@nixpkgs.nixlore.dev>
In-Reply-To: <479358@nixpkgs.nixlore.dev>
References: <479358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479358#issuecomment-3882971115
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflicts resolved. I kept the `inherit git-latexdiff;` from #463389 for now. If we decide to stick with the texlive/CTAN version instead this should be replaced by the following block.

```
  # Untracked dependencies
  git-latexdiff.deps = (orig.git-latexdiff.deps or [ ]) ++ [
    "latexdiff"
    "latexpand"
  ];
```

Ran tests (`nix-build ../../../../.. -A tests.texlive --no-out-link`) on top of `master`, `staging` has a bit too many rebuilds to test locally.
