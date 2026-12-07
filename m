From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7/10.aotriton: add filtered log build log output
Date: Mon, 07 Dec 2026 15:06:34 +0000
Message-ID: <598716.c7486257112@nixpkgs.nixlore.dev>
In-Reply-To: <598716@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716#issuecomment-7486257112
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the extra log complication, you're right it isn't really needed. Added the `TERM=dumb` to copy base nixpkgs.

Install was missed because it accidentally works for this particular project. "Ninja will build every output that is not named as an input elsewhere". I had to look it up in the [manual](https://ninja-build.org/manual.html), under default target statements.

Dropped -v making the output look like: 
```
aotriton-gfx90a-0.13b> PROGRESS [1000/21465] Building CXX object v3src/CMakeFiles/aotriton_v2.dir/flash/autotune.bwd_kernel_dk_dv/bwd_kernel_dk_dv-3decead55e528524339a904570dd714af1d58a041d478529fff853147ae76503.cc.o

# instead of 

aotriton-gfx90a-0.13b> PROGRESS [1000/21465] /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/g++ @v3src/CMakeFiles/aotriton_v2.dir/flash/autotune.bwd_kernel_dk_dv/bwd_kernel_dk_dv-8fc5bb5e388cfc358d41ec9eef112a4da033aab3c91dfe41c900f184bd3e9fe7.cc.o.rsp -MD -MT v3src/CMakeFiles/aotriton_v2.dir/flash/autotune.bwd_kernel_dk_dv/bwd_kernel_dk_dv-8fc5bb5e388cfc358d41ec9eef112a4da033aab3c91dfe41c900f184bd3e9fe7.cc.o -MF v3src/CMakeFiles/aotriton_v2.dir/flash/autotune.bwd_kernel_dk_dv/bwd_kernel_dk_dv-8fc5bb5e388cfc358d41ec9eef112a4da033aab3c91dfe41c900f184bd3e9fe7.cc.o.d -o v3src/CMakeFiles/aotriton_v2.dir/flash/autotune.bwd_kernel_dk_dv/bwd_kernel_dk_dv-8fc5bb5e388cfc358d41ec9eef112a4da033aab3c91dfe41c900f184bd3e9fe7.cc.o -c /build/aotriton/build/v3src/flash/autotune.bwd_kernel_dk_dv/bwd_kernel_dk_dv-8fc5bb5e388cfc358d41ec9eef112a4da033aab3c91dfe41c900f184bd3e9fe7.cc
```
(built against just the `gfx90a` target as it's faster process 20K items than 300K)
