From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: 3.11.1 -> 3.12.0
Date: Thu, 07 May 2026 20:47:54 +0000
Message-ID: <517674.c4400968040@nixpkgs.nixlore.dev>
In-Reply-To: <517674@nixpkgs.nixlore.dev>
References: <517674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517674#issuecomment-4400968040
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/haskell-cryptography/botan/pull/126

I created this PR in botan-low upstream, it also has explanation of the root cause of the problem.

Basically one of the tests fail now because they added this null pointer check into botan-cpp:
https://github.com/randombit/botan/pull/5521/changes#diff-5b600e6c24ea4294862a233e5b2673fb52dc7285b5abd837256a0d39c7f5cf4cR366

The immediate quick fix from botan-low side is to call the function with non-null out, by allocating a dummy memory area (on the Haskell side) which we will actually never use for anything.

I wonder would the reasonable option be to just take my patch into nixpkgs using the haskellPackages patching mechanisms, while we wait for the PR process?
