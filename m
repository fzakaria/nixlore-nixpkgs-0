From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 09 Jan 2026 01:26:22 +0000
Message-ID: <435964.c3726661431@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3726661431
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this thread[^1] which was made relatively recently (dated December of last year), here's the relevant snippet I pulled out:

> Follow-up Comment 1, sr 111357 (group administration):
> 
>> Also, for another reason, please do not download tarballs from cgit snapshots,
it puts a lot of pressure on the server especially when the git repo is large.
You should modify your build recipes to clone the git repo and do a
"git-archive" to export a tarball.
>> 
>> when you change to the "git clone, git archive" flow, you should fix your
scripts to use our latest and fastest distributed mirror system, i.e.,
> (git protocol clone url, fast) git://git.git.savannah.gnu.org
> (https clone url) https://https.git.savannah.gnu.org/

It seems like the admin consensus is that downstream packagers really shouldn't be relying on snapshots. @jian-lin if you would like to email them for more details or reply to this email thread you can do it on behalf of nixpkgs but I think they made their position clear enough already.

---

> I do not think it is a "have to". Quite the opposite, the deprecation does not seem to be a qualified backport according to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases.

There's no word for word on what to do for fetchers, but my intention is for the deprecation to act as a "warning sign" to downstream consumers in stable since the functionality of the fetcher no longer is guaranteed. If we were removing the codepath entirely then I would agree that it wouldn't be appropriate to backport since it would crash downstream evaluations but a deprecation shouldn't do that. I'm all ears for suggestions on how else to do this properly. 

[^1]: https://lists.gnu.org/archive/html/savannah-hackers/2025-12/msg00014.html
