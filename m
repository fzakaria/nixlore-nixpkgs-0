From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Tue, 30 Sep 2025 22:24:13 +0000
Message-ID: <446976.c3353986656@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976#issuecomment-3353986656
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  status-quo of adding llama-cpp-rocm and similar aliases @LunNova 
> I would really prefer if we'd drop all the -rocm aliases @mweinelt 

I think this is relatively independent of the present PR, but IMO we absolutely must drop them: they are incorrect by-design as described by @LunNova, and we're maintaining extra complexity to keep them incorrect.

> an antipattern if applied to a pkgs an entire home-manager or system

Couldn't agree more!

> Ending up with a different firefox because you enabled system-wide CUDA

Firefox depending on onnxruntime is genuinely the one time when we want dynamic linking to be dynamic, i.e. to bind _late_. Paying the rebuild costs is the easiest for now, but that was as true four years ago, and when are we going to face the underlying problem?

> Evaluation and memoization of a huge amount of packages is quite a cost for Hydra

Can we be generous to ourselves and file this as a "temporary problem"?
