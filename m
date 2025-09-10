From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 14:47:25 +0000
Message-ID: <441746.c3275320550@nixpkgs.nixlore.dev>
In-Reply-To: <441746@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#issuecomment-3275320550
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure whether it works 100% correctly, yet. The test workflow has this in its summary:
> 
> > ⚠️ Skipping comparison: stats directory is missing in the target commit.

Ah. that's a cross-over between target branch and this PR: The eval "compare" step runs as `nix-build nixpkgs/trusted/ci ...`. That means it uses the `eval.compare` code from the target branch, where the storepath change is not included. That's why the change to `combinedDir` doesn't take effect and the script can't find the stats folder.

I confirmed this works correctly when repeating these steps that CI does locally. Will be good after merge.
