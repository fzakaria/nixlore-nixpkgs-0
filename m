From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: support cross compilation
Date: Tue, 30 Sep 2025 03:58:09 +0000
Message-ID: <447041.c3349850646@nixpkgs.nixlore.dev>
In-Reply-To: <447041@nixpkgs.nixlore.dev>
References: <447041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447041#issuecomment-3349850646
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Trying some `aarch64` cross from an `x86_64` host and `qtdeclarative` seems to be trying to exec aarch64 binaries during the build
> 
> That's quite strange, especially because it builds fine from x86_64->riscv64. Maybe something changed in the rebase onto staging?. I'll try building for arm.

Do you have binfmt misc support turned on for riscv64 on the x86_64 box you're testing with? IIRC that can leak in and let a cross build succeed when it really ought not to. #61537
