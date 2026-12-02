From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: clean up .git in src
Date: Wed, 02 Dec 2026 08:50:41 +0000
Message-ID: <596033.c7340005447@nixpkgs.nixlore.dev>
In-Reply-To: <596033@nixpkgs.nixlore.dev>
References: <596033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596033#issuecomment-7340005447
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, thank you. This controversial topic has been discussed at length once. I won't be touching it for your contribution count.
> 
> Please find somewhere else to help with your LLM.

My concern isn't my contribution count, but with the breaking changes in Git v3. Per #571319, it seems likely that, once Nixpkgs adopts Git v3, `fetchgit` derivations using `leaveDotGit` without cleaning up the `.git` directories manually will stop being reproducible.

There are several different options for resolving that problem – I've iterated over the ones I can think of in the above issue – but my preferred one is simply to no longer support leaving the `.git` directory in `fetchgit` builds. And even if we settle on a different solution, the `leaveDotGit` documentation is clear it's only suitable for temporary/testing use anyway: https://github.com/NixOS/nixpkgs/blob/9dfbbd467c441c3ce8e156ffb53f27dfebb2830e/doc/build-helpers/fetchers.chapter.md?plain=1#L800-L801

I did review the discussion in #443901 about the current approach. That didn't seem to consider using `makeFlags` to set the version, which seemed to me to be preferable given all the above. But I'm very happy to hear other alternatives! I just want to minimise the number of things that get broken when Nixpkgs moves to Git v3.

Finally, while I do have a couple of LLM-assisted contributions to Nixpkgs, everything in this PR has been typed by my own hands. The lengthy expositions in the commit message are largely thanks to the habits of the upstream Git project for its own commit messages :)
