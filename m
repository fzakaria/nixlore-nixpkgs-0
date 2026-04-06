From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rt: remove
Date: Mon, 06 Apr 2026 12:00:07 +0000
Message-ID: <502889.c4192117985@nixpkgs.nixlore.dev>
In-Reply-To: <502889@nixpkgs.nixlore.dev>
References: <502889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502889#issuecomment-4192117985
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I think it would be a good idea to instead replace the outdated trees with overridden standard kernels that just set the few extra kernel options, like a slimmed down version of hardenedKernelFor, except it only touches the structuredExtraConfig.

This is orthogonal to the patch here, though: for the kernels removed this can't be done because they actually need the rt patchset to have PREEMPT_RT.

For newer kernels this _could_ be done, but isn't part of this PR at all. That being said, as outlined in https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3740441866 I don't see us adding more attributes for custo kconfig combinations some people need.
