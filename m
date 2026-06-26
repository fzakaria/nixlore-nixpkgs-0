From: "sspeaks" <sspeaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mailspring
Date: Fri, 26 Jun 2026 22:43:46 +0000
Message-ID: <535781.c4813907871@nixpkgs.nixlore.dev>
In-Reply-To: <535781@nixpkgs.nixlore.dev>
References: <535781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535781#issuecomment-4813907871
X-GitHub-Login: sspeaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened #535845 with a fix.

**Root cause:** the build zips the already-unpacked `electron.dist` into `electron.zip` only so `@electron/packager` (18.3.6) can unzip it again, and its `extract-zip` (2.0.1) dependency intermittently **deadlocks mid-extraction** on newer Node (a lost stream-completion event). The process goes completely idle — all libuv workers parked in `futex_do_wait`, main thread in `epoll_wait`, ~0 syscalls — while `---> Packaging for Ns` ticks on forever.

I reproduced the exact Hydra derivation locally and confirmed via strace: the hung `node app/build/build.js` had FDs open on `electron.zip` (read) and a half-written `libvk_swiftshader.so` (write), with no pending I/O. Because it depends on stream timing, it passed `nixpkgs-review` but hangs on Hydra.

**Fix:** skip the zip round-trip entirely — hand `@electron/packager` the unpacked Electron dist and replace its extract step with a recursive copy (`fs.cpSync`), avoiding `extract-zip`. `nix build .#mailspring` now completes instead of hanging.
