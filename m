From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Fri, 28 Nov 2025 06:28:58 +0000
Message-ID: <465497.c3588076455@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3588076455
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Be aware that `git describe` is not a reproducible command. Cloning a repo at two different times can produce different `git describe` results even if the working tree is checked out at the same commit.
> 
> Is there a reproducer to demonstrate this non-reproducibility?

1. Create repo with commit abcd123 and tag 1.0-rc1 at that commit.
2. Fetch repo at commit abc123. Capture the hash of it (and the git describe output) in Nix.
3. The next day, someone pushes a new tag on the same commit: 1.0
4. Fetches since then will be rejected by Nix, since `git describe` returns a different output and the hash does not match anymore.
