From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Sat, 14 Mar 2026 06:18:36 +0000
Message-ID: <476183.c4059707779@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#issuecomment-4059707779
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand this `compare` eval failure. It seems to be trying to look up `bazel_9` on a version of the repo where it does not exist (i.e., without my change). The actual evaluation/build checks seem to be going through fine.

In this command:
```
  nix-build nixpkgs/trusted/ci --arg nixpkgs ./nixpkgs/trusted-pinned -A eval.compare \
    --arg combinedDir ./combined \
    --arg touchedFilesJson ./touched-files.json \
    --out-link comparison
```
I am fairly sure that *neither* of these worktrees (`trusted` or `trusted-pinned`) is expected to have the PR. So how on earth does this check ever work with new packages?
