From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 19:37:38 +0000
Message-ID: <437208.c3225495374@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225495374
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "let's add changes to the nixos-test-driver to the _existing_ batching mechanism" only really makes sense if the kernel updates are more frequent than the nixos-test-driver changes.

I’m confused. By “changes to kernel packaging”, I mean things like https://github.com/NixOS/nixpkgs/pull/423933 that want to be batched with update PRs like https://github.com/NixOS/nixpkgs/pull/435344. Those are relatively rare compared to changes to stuff that affects the test driver, I think, so the main thing that is being *batched* on the branch would not be kernel updates. As I said, kernel updates happen on a roughly weekly basis, so things like QEMU and `ruff` can hit the channels much more quickly batched together with kernels than they could going into `staging`. So I guess I would say that the rough defining batching criteria is rebuilding NixOS tests – whether by changing things that are used on all NixOS systems or by changing the test driver itself – and that kernel updates just happen to be the PRs that will always be catching the train (and will be the trigger for merging into `master`).

> But maybe most of the changes about the test driver are actually about some of the packages involved, in which case using the pinned nixpkgs doesn't make sense.

Packaging changes have certainly broken the test driver, yeah. IIRC I merged a structured attributes PR from you that did so. But I think that was `staging` stuff, so it may not have helped anyway.
