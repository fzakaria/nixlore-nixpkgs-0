From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Sun, 10 May 2026 20:51:35 +0000
Message-ID: <514498.c4416318301@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4416318301
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for the radio silence on my end - I am hosting family right now.

I also took your advice to heart about pagination and so was waiting to see if there was a consensus about my edits to the man page generation before I decided whether the Savannah issue was concluded. 

I am sorry about giving you incomplete information on the Savannah issue - my experience with upstream maintainers in the past has been that maintainers strongly prefer not to deal with distributions and would much rather be handed an isolated testcase to wrangle. I certainly didn't expect a GNU maintainer to make an appearance in a Microsoft GitHub comment thread, which is at least partially why I didn't mention this issue :)

One concern I have about the proposed patch to the man page is that it relies on some internals of an.tmac which I don't believe are actually stable - I saw that some identifiers were renamed between groff 1.24.1 and current HEAD I think? These could potentially be addressed by a man.local script, but I haven't had time to look into where that is situated and whether it would be able to solve the problem durably. Of course, the man.local would also not be able to be distributed outside of NixOS, so the nix-Darwin issue remains.

I do think we are running into a pretty fundamental conflict between the intended use of groff (document typesetting) and the intended use of the nixos et al manual (large interactively searchable single page document) that is quite expected  culminating in these latency issues.
