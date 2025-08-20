From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Wed, 20 Aug 2025 18:19:58 +0000
Message-ID: <429745.c3207557442@nixpkgs.nixlore.dev>
In-Reply-To: <429745@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#issuecomment-3207557442
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we already knew the why:
1. Funky splicing of `buildPackages` vs `pkgs` which causes `useLLVM = false` at some point, making libc++ not used 
2. libunwind was being provided by `lib.optional () []` which causes it to not propagate
