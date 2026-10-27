From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:29:52 +0000
Message-ID: <518105.r5670929763@nixpkgs.nixlore.dev>
In-Reply-To: <518105@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#pullrequestreview-5670929763
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for packaging this, I'm also interested by having the Akeyless CLI available in nixpkgs, hence I reviewed your work. I'm also open to implement and maintain this package myself if you don't have the time to do so.

The main blocker here are the source URLs: they're unversioned, so the package already fails to build since upstream has shipped 1.155.0 since your initial commit.

The review suggestions depend on each other (`stdenvNoCC`, `finalAttrs`, `passthru.completionSrc`), so if you choose to apply them from the GitHub UI, you'd better use "Add suggestion to batch".

Also:
- please rename the commit and the PR title to `akeyless: init at 1.155.0`
- `aarch64-linux` should be added and `x86_64-darwin` be dropped, so please update the "Built on platform" list along with and, if you can, build on `aarch64-linux` (I can do it myself afterward if you don't have this system at hand).

FYI, this is not blocking (upstream behaviour) but worth knowing: on its first interactive run, the CLI offers to move its binary to `~/.akeyless/bin`. From `/nix/store`, this fails with `rename …: permission denied`. `akeyless update` can't work for Nix installs either, but we can't do anything about this though.

---

**Disclaimer:** this review was AI-assisted by Claude Opus 5.5.
