From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renovate
Date: Sun, 07 Sep 2025 09:22:52 +0000
Message-ID: <439811.c3263616109@nixpkgs.nixlore.dev>
In-Reply-To: <439811@nixpkgs.nixlore.dev>
References: <439811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439811#issuecomment-3263616109
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also have a 3rd option of downgrading nodejs (https://github.com/NixOS/nixpkgs/pull/440849), I think that is the easiest. To review our options are:

- bump renovate to latest on 25.05: breaking changes are made to the package
- backport the PR that fixes it with `nodejs_22`: it has 54 files changed, 1998 lines of diff, seems fragile
- downgrade to `nodejs_20` -> easy to do, later in the 25.11 release it will be "overridden" with latest renovate and will use `nodejs_22` (or later), so no extra maintenance  burden
