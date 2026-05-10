From: "g-branden-robinson" <g-branden-robinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Sun, 10 May 2026 19:44:05 +0000
Message-ID: <514839.c4416177496@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4416177496
X-GitHub-Login: g-branden-robinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @thiagokokada: Hi, _groff_ GNU maintainer here. What can I do to help?
> 
> Hi @g-branden-robinson, thanks for the offer.
> 
> Right now I would like to get us to a better situation before the cut-off (we do 2 stable releases each year, and right now we are near the branch cut-off for our first release of the year, 26.05), this is why I am suggesting us to just revert the problematic commit 732b07d4998bec1cc942481e7cf4e7287050c40b from groff.
> 
> After that, development still continues in our `master` branch. So I think **after** the branch cut-off we can revert this PR again (e.g., remove the reversal patch) and try to get #514498 in a mergeable state. It is just that right now I don't think we have enough time to fix all issues.

I understand.  Release management is my least favorite task in software engineering.
 
> BTW, I did take a look at https://savannah.gnu.org/bugs/?68326. Yes, I know that our `configuration.nix.5` is big and unconventional.

Yeah, I had no idea any real-world man pages that big existed, that people seriously use.  Now I do.

> And yes, it is fully generated from metadata and I don't think anyone in the project is an expert in *roff macros, that is why it prints multiple validation warnings. But it is also true that before groff 1.24 release it used to work well and now it is too slow.

Well, once you're over this release hump, please encourage a volunteer to work with us upstream to attack this problem.   I think @rhelmot's PR #518515 is on a promising trail.  A downside to it is that it makes the output driver think that there are multiple pages instead of just one, and throws off the accuracy of the line counter in "output warnings".  But maybe we can do something clever to wangle both the reported page _and_ output line numbers.

I'm attaching a diff that applies to the `1.24.1` tag in _groff_ Git.  It reverts commit 732b07d499 and, because the reversion causes an automated test to fail, adds that test to the `XFAIL` list.  That should keep your CI from getting angry.

[nixos-pr-514389.diff.txt](https://github.com/user-attachments/files/27572991/nixos-pr-514389.diff.txt)

Let me know if you have any problems, or if I can be of more help.
