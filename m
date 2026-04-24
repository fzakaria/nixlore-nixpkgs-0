From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils-coreutils: 0.8.0 package size 100x larger
Date: Fri, 24 Apr 2026 22:36:40 +0000
Message-ID: <507675.c4316813539@nixpkgs.nixlore.dev>
In-Reply-To: <507675@nixpkgs.nixlore.dev>
References: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675#issuecomment-4316813539
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Different inodes. My system info is in the issue - is there any additional info I can provide to help us figure out why there's a discrepancy?

Unless you or your system calls `nix-store --optimise`/nix has `auto-optimise-store` enabled - hardlinks are not going to be merged, and I believe they are duplicated in NAR too

So yeah, it is not a good idea to use hardlinks instead of symlinks in nix store
