From: "vinnybod" <vinnybod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empire-compiler: 0.4.3 -> 2.0.0
Date: Tue, 14 Jul 2026 22:25:50 +0000
Message-ID: <539461.c4974567523@nixpkgs.nixlore.dev>
In-Reply-To: <539461@nixpkgs.nixlore.dev>
References: <539461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539461#issuecomment-4974567523
X-GitHub-Login: vinnybod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds @fzakaria Hey guys sorry, my first time doing this. I appreciate the patience.

To be clear I did initially update the hash to `mjB7I9nMNjiypUoGL0lS3u7Ygn1J7QBc//GqA4IRJrM=` which seemed to be correct on my Mac. Because the failure was happening on a subset of CI tasks, I incorrectly made an assumption that there was some cache issue and tried to bandaid it with `forceFetchGit`. Then the CI was green so I thought it was the right call. Turns out it only appeared green because ofborg tasks didn't run 😅 

Full transparency, I ended up consulting Claude to help me out with debugging and figuring out the latest iteration.

It turns out that there are some dll files in the repo that exist with multiple variations of capitalization. On Mac, this gets pruned due to having a case-insensitive filesystem, resulting in a different hash on Linux and Mac. This is certainly a bug that we should fix upstream. I'm going to wait for that (probably 1.1.0) and then update this PR.
