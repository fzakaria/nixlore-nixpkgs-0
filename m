From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 22:21:23 +0000
Message-ID: <491267.c3917373392@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3917373392
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking and fixing that. OK, then it seems to me that if we're not able to do a fully clean build from source, there's less of a reason for this PR since we aren't able to remove `unfree` (and removing that would have been a tangible usability improvement for nixpkgs consumers). The PR changes don't hurt though, so I'm not opposed.

I see that your latest changes involve some patching to the module loading mechanism to make the latest version of avdump3 compatible with the older DLL from the binary distribution of the older build 8293. Wouldn't it be better to simply wait for a new binary distribution to be published containing a compatible DLL? Is there a reason we need to uptake build 9005 before it's been officially released? (I see from [the GitHub releases page](https://github.com/DvdKhl/AVDump3/releases) that all the builds after 8293 are marked as "Pre-release".)
