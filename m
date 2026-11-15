From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [Backport release-26.05] opencode{,-desktop}: 1.15.10 -> 1.19.3
Date: Sun, 15 Nov 2026 16:07:50 +0000
Message-ID: <584289.r5911640013@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289#pullrequestreview-5911640013
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

**praise:** LGTM. I checked the four files against master at the 1.19.3 commit, and the two adaptations are right for this branch: bun here is 1.3.13, so leaving out the Bun 1.4 `splitting: false` workaround is correct, and `x86_64-darwin` stays because 26.05 still supports it. The DB shim matches 1.19.3's `packages/core/src/database/database.ts`, a relative `OPENCODE_DB` joins `Global.Path.data`, and that is `$XDG_DATA_HOME/opencode` on Linux and Darwin too. The commit-check warning about `mac*` is a false positive, it comes from [31a0c572](https://github.com/NixOS/nixpkgs/pull/540738) which is already on the branch.

**question:** [v1.19.5](https://github.com/anomalyco/opencode/releases/tag/v1.19.5) is the latest v1 release, with v1.19.4 in between. Should the backport go that far instead, since #583929 asks for 1.19.5? If 1.19.5 pulls in Bun 1.4.4 and that is why you stopped at 1.19.3, it would help to say so in the body, otherwise the `Resolves` reads as if 1.19.5 were covered.

Reviewed-by: DuskyElf <DuskyElf@users.noreply.github.com>
