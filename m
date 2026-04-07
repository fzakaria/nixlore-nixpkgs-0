From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils-coreutils: 0.8.0 package size 100x larger
Date: Tue, 07 Apr 2026 18:51:16 +0000
Message-ID: <507675.c4201450744@nixpkgs.nixlore.dev>
In-Reply-To: <507675@nixpkgs.nixlore.dev>
References: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675#issuecomment-4201450744
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look at `nix build github:nixos/nixpkgs/nixpkgs-unstable#uutils-coreutils` and what that package provides is indeed a handful of binaries which add up to 1.5GB in size.

Although, all of these are actually hardlinks (what the linked patch changed). So this is not the _real_ size on disk, as this is all the same binary (you can check the inode with `ls -li`). So this is really just one real file on disk!

I think this issue can therefore be closed 👀
