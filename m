From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquidtux depends on python
Date: Thu, 11 Dec 2025 00:47:22 +0000
Message-ID: <469634.c3639549082@nixpkgs.nixlore.dev>
In-Reply-To: <469634@nixpkgs.nixlore.dev>
References: <469634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469634#issuecomment-3639549082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the change that caused this: https://github.com/torvalds/linux/commit/002621a4df3c166fab1427e8e502bc15acc26b13#diff-feb504fc2c4587fa905005dc11712a69611fc2522ac3ea794250981667ce2522
It was introduced in kernel 6.18 and that's why `linuxKernel.packages.linux_6_17.liquidtux` builds just fine but `linuxKernel.packages.linux_6_18.liquidtux` doesn't.
Not sure if that means we should add `python3Minimal` to `moduleBuildDependencies`.
cc @zowoq @K900
