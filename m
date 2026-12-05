From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.libstdcxx: build with proper thread support
Date: Sat, 05 Dec 2026 11:09:38 +0000
Message-ID: <597636.c7436976461@nixpkgs.nixlore.dev>
In-Reply-To: <597636@nixpkgs.nixlore.dev>
References: <597636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597636#issuecomment-7436976461
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken a look, this seems interesting! What I noticed is that the current libgcc.nix configures the threading model as `single`. Unfortunately I don't have a clear memory of why this is. Either I inherited it from (an older version) of gccNgPackages without too much thought, or perhaps it was a workaround for the issue that libgcc_s.so.1 currently can't be built and libgcc.a is configured against musl (*).

So maybe let's try:

- Set `gcc_cv_target_thread_file=posix` in libgcc.nix
- Manually install gthr-default.h in libgcc.nix
- Add `-isystem ${libgcc}/include` for libstdcxx.nix

Maybe that could achieve the same? I haven't tested this yet, but it could be worth investigating, unless you already have.

(*) I have a branch fixing this: https://github.com/Gskartwii/nixpkgs/tree/minboot-proper-cross-new. It basically amounts to setting up real cross-compilation within minimal-bootstrap, so it's pending on #594495.
