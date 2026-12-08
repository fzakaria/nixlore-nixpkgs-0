From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Tue, 08 Dec 2026 04:47:56 +0000
Message-ID: <563157.c7506294725@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7506294725
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The matrix in my readme pretty much just lists what ROCn knows how to build, which is everything that TheRock knows how to build (see: https://github.com/ROCm/TheRock/blob/therock-10.2/SUPPORTED_GPUS.md). The only actual hardware I have easily accessible for sanity checking is:
* gfx1036
* gfx1151
* gfx1201

I do also have some older GCN hardware I could pull from storage, but it's probably not worth testing with, since AMD don't even test it anymore.

In terms of actual sanity.... honestly, they seem surprisingly buggy, but the release from AMD appears to have the same bugs as mine.... specifically, basic matrix multiply is broken on gfx1036 iGPUs without workarounds (https://github.com/ROCm/rocm-systems/issues/13469), and JAX's float16 arcsin is miscompiled on gfx11 and gfx12 as a result of an LLVM bug (the likely fix for which was taken up after 10.2: https://github.com/llvm/llvm-project/pull/226898).

I've also realized I have to do a bit more building than I thought, still, so it'll probably be another day before my cache is complete.
