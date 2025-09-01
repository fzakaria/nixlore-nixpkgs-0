From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: holos: build failure in restricted environment (Darwin)
Date: Mon, 01 Sep 2025 02:55:34 +0000
Message-ID: <438457.c3240718940@nixpkgs.nixlore.dev>
In-Reply-To: <438457@nixpkgs.nixlore.dev>
References: <438457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438457#issuecomment-3240718940
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it appears either the issue is resolved or the nix sandbox is being incorrectly reported as active in the CI https://github.com/NixOS/nixpkgs/pull/439037#issuecomment-3240716443 . In particular

```sh
nixpkgs-review -- \
    pr 439037 \
    --no-shell \
    --no-headers \
    --print-result \
    --build-args="-L"
```

succeeds in CI with the nix sandbox enabled on all platforms https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/17366167506/job/49293294279 .
