From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pass-git-helper: 4.1.0 -> 4.3.0
Date: Sun, 17 May 2026 16:18:05 +0000
Message-ID: <521275.c4471353584@nixpkgs.nixlore.dev>
In-Reply-To: <521275@nixpkgs.nixlore.dev>
References: <521275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521275#issuecomment-4471353584
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could indeed use `mktemp`. However, it seems like the relevant test is run as part of the build phase. Hence we need to use
```nix
preBuild = ''
  export HOME="$(mktemp -d)"
'';
```
Note that I would quote the process substitution for robustness.

Is this preferable?
