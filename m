From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Wed, 09 Dec 2026 09:05:40 +0000
Message-ID: <564975.c7545968894@nixpkgs.nixlore.dev>
In-Reply-To: <564975@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#issuecomment-7545968894
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > For context: the desktop app I split out of this PR is now up as a draft, built from source: #599573 (`theme-forge-nebular-fusion: init at 0.8.0`).
> > > It depends on this PR. Its sidecar and payloads come from the three packages added here, so until this one merges, #599573 also shows these four commits. Only its last commit belongs to it. No action needed here; I'll rebase it onto `master` once this PR lands.
> > 
> > 
> > So... why exactly have you put it out of this pr?
> 
> Mostly to keep this one reviewable and mergeable on its own. When you reviewed it, Nebular Fusion was still a repackaged prebuilt app bundle. Doing it properly meant a Rust/Tauri source build with vendored Cargo dependencies, a frontend build and Linux GUI dependencies. That's a different builder and a much bigger review than three buildNpmPackage CLIs.
> 
> The dependency only goes one way: Nebular Fusion uses these three packages, but they don't need it. So this PR can land as it is, while #599573 gets its own review without holding up the packages you've already approved.

Speaking from my own experience, I can tell you that this approach is not always met with approval. As a general rule: the commit you have now separated out builds upon the commits in this PR. Furthermore, your reasoning is, on the whole, problematic. Every commit in nixpkgs must  remain functional on its own. This means:

- first commit -> works on his own.
- second commit -> needs eventually stuff from the first commit and works than on his own
- third -> needs eventually the two commits before and works than on his own.

I’ve taken a look at your commits, and as far as I can tell, the only dependency involved in your PR is the requirement for you to add yourself to the maintainers list—which is what your first commit does. Otherwise, your PR currently consists of three completely independent packages that have nothing to do with one another, except for the fact that they relate to another commit—one that’s part of a separate PR. What happens if this PR gets merged, and then, when we reach the subsequent PR, we discover that all the packages added here need to be rewritten because your consumer suddenly requires behavior that isn’t covered by the current implementation? You’d end up with four commits regardless, since every change to a package counts as an individual commit.
