From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _4ti2: fix static builds
Date: Mon, 16 Nov 2026 12:48:27 +0000
Message-ID: <585571.c6916856343@nixpkgs.nixlore.dev>
In-Reply-To: <585571@nixpkgs.nixlore.dev>
References: <585571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585571#issuecomment-6916856343
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alejo7797 
> Is the issue related to the `CHECK_TRAPV` macro? That's the error I run into when building `pkgsStatic._4ti2`:
> 
> ```
> configure flags: --disable-dependency-tracking --prefix=/nix/store/vn7kx0smkcmiqd48lbs9pz8m2691nh6r-4ti2-static-x86_64-unknown-linux-musl-1.6.16 --enable-static --disable-shared --disable-shared --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-musl
> [...]
> checking whether C compiler accepts -ftrapv... yes
> checking whether -ftrapv actually seems to work for int... configure: error: in '/build/source':
> configure: error: cannot run test program while cross compiling
> ```
> 
> I imagine `./configure` gives up on that test as soon as `--build` != `--host`.
> 
> I hope omitting `--build=...` doesn't break cross builds. I tested that a bit (x86_64-linux -> aarch64-linux) and nothing broke so presumably it is fine.

Yeah, that's exactly it.  Of course, during a static build, an executable (of appropriate machine type) can run, but the configure script's earlier cross-compile check makes it think that the executable won't run, so it doesn't try an errors out.  Removing `--build` stops the check from running and it tries to run an executable to see if it can instead.  Removing `--build` doesn't (seem to) hurt cross compiles, as long as `--host` is present.
