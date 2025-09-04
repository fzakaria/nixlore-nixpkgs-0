From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 16:14:19 +0000
Message-ID: <437208.c3254464289@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254464289
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bikeshed

I mean, in the analogy we're essentially discussing the terminology for the nuclear power reactor instead of the details of the bikeshed ;-) 

> To join in with this naming bikeshed: I'm convinced by @wolfgangwalther's argument that the proposed branch is fundamentally about doing kernel updates. Batching changes to be merged with those updates into master sounds like a secondary use of the branch.

If this is about _version_ updates, then not really: my expectation is that version updates of kernels go into the branch, but we essentially merge immediately after. That's the reason we don't use staging, we want to push kernel updates out quickly.

If this is about "updates" in a broader sense to the kernel expressions then yes, but it's a subset of what's going to be batched with version updates.

> That's because staging-nixos can easily be mistaken to mean "anything related to NixOS can go in there, even the things with many package rebuilds".

That's fair.

> With kernel-updates it's very unlikely that wrong things are merged into this branch. And everything that is OK to merge there will be hinted at by the respective label, which mentions it in the description.

Considering that I'd expect weekly merges and we have rules about high-rebuild packages going into staging, I wouldn't consider this much of a threat though. `kernel-updates` is not a good name either IMHO because it undercommunicates _what_ is supposed to go into it.

Given your reasoning, wdyt think of `batch-with-kernel-updates`? That should communicate the intent a bit better and we have to document the rest anyways.
