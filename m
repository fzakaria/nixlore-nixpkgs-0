From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rt: remove
Date: Thu, 02 Apr 2026 12:48:49 +0000
Message-ID: <502889.c4177635962@nixpkgs.nixlore.dev>
In-Reply-To: <502889@nixpkgs.nixlore.dev>
References: <502889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502889#issuecomment-4177635962
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't replacing it with the latest upstream kernel (no patches, as it was merged) with the same kconfig work?

I feel like there's a misunderstanding:

* you explicitly need to set CONFIG_PREEMPT_RT=y which we don't do by default, so for newer kernels you don't get around rebuilding anyways.
* this PR only removes the rt-trees for older kernels. For 6.12+ the patches are indeed mainlined, so you only need to adjust kconfig. This was at no time the scope of these package-sets in nixpkgs master however.

I'd argue that rt kernels are mostly useful for specialized devices/appliances where you want to have a custom kconfig anyways. So you don't get around a rebuild anyways which is why my recommendation would be to use `linuxKernel.manualConfig` and build a kernel with a custom kconfig then.
