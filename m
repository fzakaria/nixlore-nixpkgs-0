From: "LanceHardwoodXXX" <LanceHardwoodXXX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 26 Oct 2025 16:42:31 +0000
Message-ID: <448456.c3448685981@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3448685981
X-GitHub-Login: LanceHardwoodXXX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for doing all that bisecting! That's a massive effort.

I have a data point that could be very helpful for narrowing down the search. You mentioned you had to go back to July (d325fb7) to find a good commit and that it was "already broken in September" for you.

This is interesting, because my system is on a September commit and DaVinci Resolve is working perfectly for me with AMD GPU.

My nixos-version is:

25.11.20250910.ab0f360 (Xantusia)
This means my system is on commit ab0f360, which is from September 10th, 2025.

Since your "good" commit is from July and your "bad" commit is from sometime in September, but my "good" commit is from September 10th, it strongly suggests:

The regression was introduced sometime after July 19th.

The regression was fixed again sometime before September 10th.

This means you might not have to bisect all the way from July. The fix must be somewhere between whatever "bad" September commit you tested and my "good" commit (ab0f360).
