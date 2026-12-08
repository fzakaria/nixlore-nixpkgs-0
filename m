From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokapi: backport CVE-2026-138383
Date: Tue, 08 Dec 2026 14:13:03 +0000
Message-ID: <599078.c7519665087@nixpkgs.nixlore.dev>
In-Reply-To: <599078@nixpkgs.nixlore.dev>
References: <599078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599078#issuecomment-7519665087
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

Firstly, thanks for the pr.

I am not sure of the protocol on this sort of things, that being trying to cherry pick upstream commits to fix CVE's. Prior CVE's I/we have just waited for a new release to be cut and bumped to that ASAP. 

I am not sure I love the idea of trying to pull specific commits to fix CVE's in, as much has changed in the general codebase between the last release and the addition of the code we are backporting here, see the commit log for an idea of just how many https://github.com/Forceu/Gokapi/commits/master/.  To me this means there is non trivial hazard of us introducing bugs with this backport.

And the CVE is also very mild. The most it seems to allow for is an attacker who is authorised to upload files already filling the disk. Which seems to me a pretty minor hazard easily managed by both the fact that malicious users can be removed and the gokapi storage can be pointer at a partition/dataset/subvolume with a limited fixed size. 

So, with the the me major risk of this backport and the small scale of the issue it solves, I think we should not bother with this. 


EDIT: sidenote, this pr does not seem to have filled in/used the pull request template properly. Would be good to use that, makes it much easier to follow.
