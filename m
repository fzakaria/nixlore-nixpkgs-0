From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Sun, 30 Nov 2025 07:47:42 +0000
Message-ID: <465497.c3592326891@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3592326891
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Be aware that `git describe` is not a reproducible command. Cloning a repo at two different times can produce different `git describe` results even if the working tree is checked out at the same commit.
> > 
> > 
> > Is there a reproducer to demonstrate this non-reproducibility?
> 
>     1. Create repo with commit abcd123 and tag 1.0-rc1 at that commit.
> 
>     2. Fetch repo at commit abc123. Capture the hash of it (and the git describe output) in Nix.
> 
>     3. The next day, someone pushes a new tag on the same commit: 1.0
> 
>     4. Fetches since then will be rejected by Nix, since `git describe` returns a different output and the hash does not match anymore.

So the non-reproducibility is brought by `fetchTags` ~or `deepClone`~, and such non-reproducibility might affect hash stability by the use of `postFetch` or `postCheckout`.

Considering this, let's avoid the use of `fetchTags`, but name the tag reference as its original name (`refs/tags/*`) instead of just `FETCH_HEAD`. If applied, `git describe` will work deterministically inside `postCheckout` when specifying `fetchgit { tags = ...; }`.

As for unstable versions that specifies the Git revision directly but still want `git describe` to describe the last tag, we could introduce a new attribute `extraTags` or make `fetchTags` to optionally take a list. (The latter requires `__structuredAttrs = true` that PR #464475 introduces.)

Cc: @bjornfor @me-and
