From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Sat, 14 Feb 2026 20:22:11 +0000
Message-ID: <490123.c3902457588@nixpkgs.nixlore.dev>
In-Reply-To: <490123@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#issuecomment-3902457588
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I patched my nixpkgs-unstable with this PR and have this error while patching nvidia:
> 
> ```
> nix log /nix/store/z7bnfzvfig6ass2rd233i21w4h1q0zpg-nvidia-open-6.19-580.126.09.drv | \cat
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/6cwp60d49x578yyzzwa7i9pzl0d4fj7p-source
> source root is source
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> applying patch /nix/store/p63zii7q3wmd5993da5ja9m6246rl3km-kernel-6.19.patch
> patching file kernel-open/nvidia-uvm/uvm_hmm.c
> Hunk #1 FAILED at 2140.
> 1 out of 1 hunk FAILED -- saving rejects to file kernel-open/nvidia-uvm/uvm_hmm.c.rej
> patching file kernel-open/nvidia-uvm/uvm_pmm_gpu.c
> Hunk #1 succeeded at 175 (offset -2 lines).
> Hunk #2 succeeded at 3117 (offset 116 lines).
> Hunk #3 FAILED at 3068.
> Hunk #4 succeeded at 3282 (offset 126 lines).
> Hunk #5 FAILED at 3172.
> Hunk #6 FAILED at 3316.
> 3 out of 6 hunks FAILED -- saving rejects to file kernel-open/nvidia-uvm/uvm_pmm_gpu.c.rej
> ```
> 
> I then tryed @cmspam version like this ( removed nixpkgs patch from this PR before) : https://forge.onyx.ovh/eymeric/flake/commit/6693a4a0c9e2a035c91162756b7ec62269a98db3 And it seems ok

The version of nvidia you are using  here (580.126.09), this patch does not work on. The patch works for 590.48.01 only.

The non-open version of 580.126.09 builds for me without any patch. I have not tested open version.
The non-open version of 590.48.01, just like the open version, requires this patch, and builds with it, from my testing.

Perhaps if you used the configuration I pasted, you're using the newer version of the module, by setting the version to latest? The patch is essentially the same, I think. So probably if you check, you'll find you're on 590.48.01 now, while you were previously trying to build an older version.

Try setting:
base = config.boot.kernelPackages.nvidiaPackages.latest;
open = true;

and I think the patch in this PR will work for you.

But, if the patch in this PR is to be applied to versions which are not 590.48.01, I think it will need to be modified not to do so.
