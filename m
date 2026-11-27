From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awscli: deprecate and mark for removal in 27.05
Date: Fri, 27 Nov 2026 04:41:23 +0000
Message-ID: <583585.c7210013960@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585#issuecomment-7210013960
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What do you think?
> 
> IMHO, remove before 27.05 because this way we can remove `pacu` as well if upstream doesn't migrate.

Thanks for the feedback @fabaff!

Agreed, we should remove `awscli` before 27.05 branch-off. Otherwise 27.05 would ship AWS CLI v1, which reaches end of support on 15/07/2027, while 27.05 is supported until the end of 2027.

I updated the PR to deprecate the awscli package in 26.11:

1. **This PR (backported to 26.11 #567567):** deprecate `awscli` with `meta.problems.removal` and announce it in the 26.11 release notes, so stable users are warned for 26.11 release. `pacu` get the same deprecation warning (removed in 27.05 unless upstream migrates to AWS CLI v2).
2. **Before the 27.05 branch-off:** remove `awscli` and `pacu` packages.

I'll leave this PR open a little longer for other feedback before merging :)
