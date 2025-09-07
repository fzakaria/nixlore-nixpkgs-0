From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kworker hangs on Ryzen 7 7730U
Date: Sun, 07 Sep 2025 22:00:59 +0000
Message-ID: <440740.c3264096197@nixpkgs.nixlore.dev>
In-Reply-To: <440740@nixpkgs.nixlore.dev>
References: <440740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440740#issuecomment-3264096197
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have a similar problem on my desktop (R9 5900XT, RX 580). It seems an awful lot like this bug: https://lore.kernel.org/all/CADnq5_PdzYSzFL7KDsPV7zqX2avwn-NhSJqyVVPYF9LOMEyhWg@mail.gmail.com/.

The [fix](https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=aa5fc4362fac9351557eb27c745579159a2e4520) was committed to master and is apparently present in 6.17-rc2, but the [regressing patch](https://web.git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c?h=linux-6.12.y&id=71598a5a7797f0052aaa7bcff0b8d4b8f20f1441) was applied to 6.12 two weeks later without the fix. The regression was introduced with 6.12.44; coincidentally, I updated on friday and had two graphics freezes since then while my system was seemingly perfectly stable before.
