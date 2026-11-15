From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _4ti2: fix static builds
Date: Sun, 15 Nov 2026 18:07:04 +0000
Message-ID: <585571.r5911940608@nixpkgs.nixlore.dev>
In-Reply-To: <585571@nixpkgs.nixlore.dev>
References: <585571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585571#pullrequestreview-5911940608
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the issue related to the `CHECK_TRAPV` macro? That's the error I run into when building `pkgsStatic._4ti2`:
```
configure flags: --disable-dependency-tracking --prefix=/nix/store/vn7kx0smkcmiqd48lbs9pz8m2691nh6r-4ti2-static-x86_64-unknown-linux-musl-1.6.16 --enable-static --disable-shared --disable-shared --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-musl
[...]
checking whether C compiler accepts -ftrapv... yes
checking whether -ftrapv actually seems to work for int... configure: error: in '/build/source':
configure: error: cannot run test program while cross compiling
```
I imagine `./configure` gives up on that test as soon as `--build` != `--host`.

I hope omitting `--build=...` doesn't break cross builds. I tested that a bit (x86_64-linux -> aarch64-linux) and nothing broke so presumably it is fine.
