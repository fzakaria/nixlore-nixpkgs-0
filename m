From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: clean up .git in src
Date: Tue, 08 Dec 2026 17:06:05 +0000
Message-ID: <596033.c7524562373@nixpkgs.nixlore.dev>
In-Reply-To: <596033@nixpkgs.nixlore.dev>
References: <596033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596033#issuecomment-7524562373
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the direction this PR take.

> There are several different options for resolving that problem – I've iterated over the ones I can think of in the above issue – but my preferred one is simply to no longer support leaving the `.git` directory in `fetchgit` builds. And even if we settle on a different solution, the `leaveDotGit` documentation is clear it's only suitable for temporary/testing use anyway:

Though deprecating `fetchgit`'s `leaveDotGit` argument is not directly relevant to this change, I'm also in favour of limiting the use of `leaveDotGit`.
As a less radical change, I proposed in PR #598553 to warn about `fetchTags` and `deepClone`'s implicit enabling `leaveDotGit`, and intend to eliminate such an implicit behaviour.
