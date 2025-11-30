From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Sun, 30 Nov 2025 08:54:34 +0000
Message-ID: <465497.c3592364587@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3592364587
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the non-reproducibility is brought by `fetchTags` or `deepClone`, and such non-reproducibility might affect hash stability by the use of `postFetch` or `postCheckout`.
> 
> Considering this, let's avoid the use of `fetchTags`, but name the tag reference as its original name (`refs/tags/*`) instead of just `FETCH_HEAD`. If applied, `git describe` will work deterministically inside `postCheckout` when specifying `fetchgit { tags = ...; }`.
> 
> As for unstable versions that specifies the Git revision directly but still want `git describe` to describe the last tag, we could introduce a new attribute `extraTags` or make `fetchTags` to optionally take a list. (The latter requires `__structuredAttrs = true` that PR #464475 introduces.)

Nice!
