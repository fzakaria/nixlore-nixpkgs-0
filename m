From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Wed, 09 Dec 2026 11:25:50 +0000
Message-ID: <598551.c7549442616@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#issuecomment-7549442616
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112550.A-NPfu2-YR0EPjZ8jYs2E-eygw_lY5BNm_Cpvhd7kcg@z>

I suspect it was due to flags fetched from the upstream affecting the `git describe` result. `deepClone` partially implies `fetchTags` when `leaveDotGit` is explicitly or implicitly `true`.
If this is the case, @me-and's PR or this PR should stablise the hash.

Update:
It turns out that the `uradvd`'s previous hash mismatch is independent to its hash mismatch here, and the hash mismatch here is caused by the `/p` in the `sed` command resulting in the version to be repeated twice.
It is now fixed.

See the discussion at https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4855884414

> Lets nuke it.

It's okay for you to drop it. Given it won't break other stuff, you have the final say as its maintainer.
Still, package dropping needs to go through a separate PR, since it is kinda out of this PR's scope.

Update:
me-and created the dropping PR #596033. I'll merge it if you approve it there.

> I might very well be one of ten users of the software.

There isn't a required user base for a piece of software to be packaged in Nixpkgs as long as someone is willing to maintain it.

> The original author thought it to be amusing to not have a proper version scheme but to require git for the job.

It's actually not uncommon, considering 100+ packages in Nixpkgs are still using `leaveDotGit = true`.
We can patch them away in most cases.

> Since git v3 this might be a proper bad idea.

Both @me-and's PR and my PR will eliminate the need of `leaveDotGit` for this pcakage, which should make it immune to the Git v3 issues.
