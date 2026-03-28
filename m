From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.18.2 -> 0.19.0
Date: Sat, 28 Mar 2026 21:38:19 +0000
Message-ID: <504492.c4148860274@nixpkgs.nixlore.dev>
In-Reply-To: <504492@nixpkgs.nixlore.dev>
References: <504492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504492#issuecomment-4148860274
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update @haskelious! The version bump looks clean — I built and tested it on x86_64-linux, all Go tests pass, version check passes, and `vendorHash` is correctly unchanged (no `go.mod`/`go.sum` changes upstream). Formatting passes `nixfmt` too.

I spotted a few pre-existing nits in the file (not introduced by your PR). Totally optional to fix here, but since you're already touching the file, it might be a nice opportunity:

- **Line 104**: typo in comment — `cuda_ccl` should be `cuda_cccl`
- **Line 126**: `"--set-default OLLAMA_VULKAN : '1'"` — the `:` looks like a copy-paste from `--suffix` syntax. `--set-default` takes `KEY VALUE`, so it should be `"--set-default OLLAMA_VULKAN '1'"`
- **Line 264**: typo in comment — `se` should be `see`
