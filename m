From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Sun, 30 Nov 2025 22:44:59 +0000
Message-ID: <466331.c3593717239@nixpkgs.nixlore.dev>
In-Reply-To: <466331@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#issuecomment-3593717239
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script being all or nothing is actually one of the reason I just put it all in this PR here. But we could seperate that out, I mostly just had to do it to also prove that it all still works. But I could definetly split the bin updates and also the src updates in a new PR.

I see four potential splits here:
- writerside and aqua
- deprecations, including the renames, even if we don't actually update src builds yet
- bin updates
- src updates (should not be merged before 2025.3 stable is used) 

(could also just do all depreciation in one pr, including ws/aq) 

What do the others think? In any case I would suggest we wait with merging any src updates

I'd still want to backport this all to 25.11 to prevent any hassles with backporting anything later. We have generally backported Jetbrains IDEs updates in the past, though we have been pretty inconsistent about it. 

We could not backport the src updates, but as far as I can tell except for the name and a new version, they are essentially the same as the old community builds. At the end the biggest change here really just seems to be that the community/OSS builds have no binary distribution anymore.
