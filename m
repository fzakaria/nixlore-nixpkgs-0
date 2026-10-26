From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 26 Oct 2026 23:21:45 +0000
Message-ID: <565635.c6429675503@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6429675503
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not immediately sure whether it will be possible to construct a before/after test, because of the second branch of the `preInstall`. When building e.g. `pkgsCross.aarch64-multiplatform.treefmt.go`, that branch triggers, and then it deletes the binaries that were built via `GOOS`/`GOARCH` (e.g. the target platform binaries)... leaving just the binaries for the build system, which are then used. An epic waste of a build which is then patched up to obscure the issue. (See #567671 which is a dependent of this PR and cleans up the logic.)

I'll keep looking for a case though, and even if I can't find one I'll make a follow up after this round of related PRs is merged with a test to hopefully avoid this regressing.
