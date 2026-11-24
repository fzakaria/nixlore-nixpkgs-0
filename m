From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datalad: migrate wrapper to by-name
Date: Tue, 24 Nov 2026 22:42:56 +0000
Message-ID: <592364.c7146559060@nixpkgs.nixlore.dev>
In-Reply-To: <592364@nixpkgs.nixlore.dev>
References: <592364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592364#issuecomment-7146559060
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had at least two years to do such a mass migration ("treewide" update) and it hasn't been a priority. The `all-packages.nix` approach is much cleaner for these packages.

We've evolved to use `pkgs/by-name` when we can build the whole python application there and nobody needs the library. `cairo`, `scalene`, etc. have stubs in by-name because they are 1) libraries that 2) have a CLI, and 3) how we did things a couple of years ago.

My major concern is these changes can have unintended consequences (see `ollama`).  My other concern is that your recent PRs all appear to be AI-generated without the appropriate disclosures. Those disclosures signal the reviewer to take a much closer look.

We're also in a crunch to get `release-26.11` out the door. This is the time to fix broken packages; stylistic adjustments can wait until we're between releases.

How about looking at  https://malob.github.io/nix-review-tools-reports/ and finding a package to fix. It would help us release and be a good learning experience.
