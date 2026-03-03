From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pandoc_3.7.0.2_=E2=86=92_3.11?=
Date: Tue, 03 Mar 2026 17:48:48 +0000
Message-ID: <461018.c3992630961@nixpkgs.nixlore.dev>
In-Reply-To: <461018@nixpkgs.nixlore.dev>
References: <461018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461018#issuecomment-3992630961
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are still tracking Stackage LTS 24. Stackage Nightly has pandoc 3.9. There are two options/timelines for getting pandoc 3.9 into Nixpkgs.

- We upgrade to Stackage Nightly which I've been interested in doing for a while now. The past tells us that this may take 1-3 months with current Haskell maintainer availability or even longer if we encounter bigger roadblocks.
- We stop tracking Stackage Nightly for pandoc or make the latest version of pandoc available at the top level (while keeping the Stackage LTS version in haskellPackages which may be easier). pandoc is a nontrivial project with a lot of interdependent packages that don't have any goals of API stability that also has a lot of reverse dependency, so this change likely means a lot of initial and ongoing maintenance work. For this reason, I've proposed (a long time ago: https://github.com/NixOS/nixpkgs/issues/190542) that we do this if a maintainer of pandoc commits to this ongoing work.

  Otherwise, it will be a lot of additional work that I *personally* (given how things have been going) will be doing which will further delay Haskell package set updates etc. pp. Even though I really think we ought to provide a more up to date version of pandoc, I desperately want to avoid that situation since we already lack the time to maintain the Haskell package set to the high standard we had been managing a few years ago (and on a personal note, I can feel myself loosing motivation), so I don't want to commit the Haskell team to more work if we can avoid it.

If anyone interested wants to pursue a low commitment first step, they can look into getting `haskellPackages.pandoc_3_9` to build on current  `haskell-updates` (or `pandoc_3_8_3` on master, but that probably won't last…).
