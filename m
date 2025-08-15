From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Fri, 15 Aug 2025 14:31:40 +0000
Message-ID: <429745.c3191644175@nixpkgs.nixlore.dev>
In-Reply-To: <429745@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#issuecomment-3191644175
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `buildPackages` uses libstdc++, then it's correct for the Rust compiler to link against it, right?

No because it's linking from something like `pkgsLLVM.buildPackages.hostPackages.llvmPackages`. At that stage, it is pre-LLVM so it ends up not linking to libc++.
