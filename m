From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{26,27}: clean up preInstall phase
Date: Thu, 12 Nov 2026 16:33:15 +0000
Message-ID: <567671.r5878068000@nixpkgs.nixlore.dev>
In-Reply-To: <567671@nixpkgs.nixlore.dev>
References: <567671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567671#pullrequestreview-5878068000
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

based on the logic in https://github.com/golang/go/blob/go1.27.4/src/cmd/dist/build.go#L545-L573, this seems quite correct to me. i appreciate that the previous pr removing the misuse of `targetPlatform` makes it so that this entire second branch is useless (since `make.bash` never even knows what `targetPlatform` is). the rest of the logic seems right, especially the definition of `isCrossGo` given it aligns with the exact same check upstream does in the build script i linked.

would appreciate one more pair of eyes (@RossSmyth?) to double-check that this makes sense, but as far as i know, this looks good. built `go` on a quite a few different native/static/cross/cross-but-not package sets and the outputs look the same as before in all cases. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
