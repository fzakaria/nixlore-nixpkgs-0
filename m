From: "cyrusknopf" <cyrusknopf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingdb: init at 1.20
Date: Fri, 13 Feb 2026 11:35:47 +0000
Message-ID: <485369.rc2803768589@nixpkgs.nixlore.dev>
In-Reply-To: <485369.rc2803477075@nixpkgs.nixlore.dev>
References: <485369@nixpkgs.nixlore.dev> <485369.rc2803477075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485369#discussion_r2803768589
X-GitHub-Login: cyrusknopf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix

Thanks for clearing up regarding 'downloading', and for the explanation of the term 'vendoring', which I wasn't familiar with.

I like the idea of packaging our forked `minio` exclusively for `turingdb` and using `callPackage`, but I am not familiar with this and would have to do some reading on it.

I don't have loads of time to iterate on this right now, but it would be great for us to reach a packaging without having to build via `dependencies.sh`.

I think packages like `bison`, `flex` etc. should be easy to move from `dependencies.sh` to an explicit import from `nixpkgs`, but am unsure about this such as `faiss` and `openblas`. 

Do you have any experience on how granular packages like `openblas`  are built for `nixpkgs? I am aware most packages have targets for different broad architectures (x86, aarch, etc), but we recently had problems with building on machines with different instruction-sets (specifically AVX512 and FMA instructions). Ideally we would like a system running turingdb to take full advantage of the processor running it.

RE package versioning: I have pinned a few packages to certain versions in the flake I use for my dev environment for TuringDB, so that would be a good option.
