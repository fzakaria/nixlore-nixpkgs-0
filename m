From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] linuxPackages.aws-neuronx: init at 2.31.7.0
Date: Thu, 03 Dec 2026 02:44:33 +0000
Message-ID: <595345.c7365811103@nixpkgs.nixlore.dev>
In-Reply-To: <595345@nixpkgs.nixlore.dev>
References: <595345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595345#issuecomment-7365811103
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this module support kernel 5.10? Both [`x86_64-linux`](https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.linuxKernel.packages.linux_5_10.aws-neuronx.x86_64-linux) and [`aarch64-linux`](https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.linuxKernel.packages.linux_5_10.aws-neuronx.aarch64-linux) of `linuxKernel.packages.linux_5_10.aws-neuronx` costs near 5 hours before the job failed with `Log limit exceeded` as spamming
> 
> ```
> mkdir: cannot create directory '/nix/store/xxx-linux-5.10.275-dev/lib/modules/5.10.275/build/.tmp_xxx': Permission denied
> ```
> 
> in their log: [`x86_64-linux`](https://hydra.nixos.org/build/355851755/step/1/log) and [`aarch64-linux`](https://hydra.nixos.org/build/355951777/step/1/log). These hanging jobs would block Hydra https://hydra.nixos.org/jobset/nixos/release-26.05 uploading new channel release to https://releases.nixos.org/?prefix=nixos/26.05/ as it has to wait for all queued jobs in a evaluation finishes. They can be built on 5.15 with [`x86_64-linux`](https://hydra.nixos.org/build/355951989) or [`aarch64-linux`](https://hydra.nixos.org/build/355952002) with in a minute.

ah hmmmmm.... thanks for flagging.... 5.10 is supported. I looked into this and it seems this is a `__structuredAttrs` issue.`M=$(PWD)` isnt passed correctly. Making it `M:=$(PWD)` fixes the issue. This isn't an issue on any other kernel version it also seems.

it also looks like this kernel version is only supported on 26.05 (which is EoL). I'll backport the fix to the stable branches just in case, but I don't expect this to really be an issue for much longer. But thank you for flagging.
