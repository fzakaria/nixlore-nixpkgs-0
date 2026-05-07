From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrustc.bootstrap: fix build
Date: Thu, 07 May 2026 22:43:46 +0000
Message-ID: <517833.rc3205106025@nixpkgs.nixlore.dev>
In-Reply-To: <517833.patch.bc672dd0eb66@nixpkgs.nixlore.dev>
References: <517833@nixpkgs.nixlore.dev> <517833.patch.bc672dd0eb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517833#discussion_r3205106025
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix

We should be able to substitute in our own `llvm_20` from Nixpkgs, to avoid building that here (I am assuming it is built since there's no other way to get an LLVM that I can see, but I haven't tried a build yet). Also see the commented lines 67 and 79. This is the same major version as upstream rustc 1.90.0.

```
~> rustc +1.90.0 --version --verbose
rustc 1.90.0 (1159e78c4 2025-09-14)
binary: rustc
commit-hash: 1159e78c4747b02ef996e55082b704c09b970588
commit-date: 2025-09-14
host: x86_64-unknown-linux-gnu
release: 1.90.0
LLVM version: 20.1.8
```
