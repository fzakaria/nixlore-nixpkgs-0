From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Fri, 24 Oct 2025 16:24:23 +0000
Message-ID: <454818.c3443980230@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3443980230
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 are you running into any of the issues linked from here https://github.com/NixOS/nixpkgs/pull/444225#pullrequestreview-3372191316 or related in attempting to complete nixpkgs-review on this PR? 

I realize this PR is quite rightly **removing** the sbcl dep from the `python3Packages.kaleido` package, but I wonder if the review is still attempting to induce sbcl recompilation, while the cache and build are likely still broken on darwin,
https://hydra.nixos.org/job/nixpkgs/trunk/sbcl.aarch64-darwin -->
https://hydra.nixos.org/build/310740111
for some other associated package and if that's blocking the completion of the review process. If so, I believe the sbcl cache should still be intact on linux platforms, 
https://hydra.nixos.org/job/nixpkgs/trunk/sbcl.x86_64-linux -->
https://hydra.nixos.org/build/310740114
and hopefully not a blocker to review there ;)!
