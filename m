From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Mon, 10 Aug 2026 10:14:51 +0000
Message-ID: <548582.r4895414154@nixpkgs.nixlore.dev>
In-Reply-To: <548582@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#pullrequestreview-4895414154
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First disclaimer: I am by and large only looking at the Ceph changes, not e.g. at the Cython parts because I am not familiar enough with those to say much about them.

Second disclaimer: I have not yet built or tested any of this, however if the tests pass for other people that's fine by me. I'm still shaving some yaks and will hopefully get to test this patch eventually.

Looking at the latest version of the proposed changes it looks like the *arrow-cpp* changes have been moved into a patch rather than invoking *sed* during the build, which is a change I approve of, since this will cause failures in case the patch fails to apply.

some more (fully optional) opinions on the patch
I guess if the patch were to use some sort of conditional on the version of arrow it could be made to use something like the C++ equivalent of a typedef for the span so it would work with both versions, and could then be upstreamed.
However I fully understand if you don't want to go the extra mile here, this patch is great and I appreciate it as-is as it allows us to use the newer *arrow-cpp* version.

*Edit*: I also [agree on the commit messages](https://github.com/NixOS/nixpkgs/pull/548582#pullrequestreview-4892298017); they could be a tad more verbose (and ideally include a body explaining the rationale, in addition to just the subject line).
