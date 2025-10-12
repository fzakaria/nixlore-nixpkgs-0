From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Sun, 12 Oct 2025 23:49:54 +0000
Message-ID: <431477.c3395478067@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3395478067
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW rebasing this on top of master and cherry-picking #446259 leads to

```
$ nix-build -A pkgsCross.aarch64-android.llvmPackages.compiler-rt-libc
/nix/store/p6qj2nx1dibc4ja7ivr84sf5qg7029gy-compiler-rt-libc-aarch64-unknown-linux-android-21.1.1

$ nix-build -A pkgsCross.aarch64-android.llvmPackages.compiler-rt-no-libc
/nix/store/rfrgfji7mc056azgwx1j1mw63648660q-compiler-rt-aarch64-unknown-linux-android-21.1.1

$ nix-build -A pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-libc
/nix/store/g0x1wbskqcrb609l9bavkgiasb2iqxwj-compiler-rt-libc-aarch64-unknown-linux-android-21.1.1

$ nix-build -A pkgsCross.aarch64-android-prebuilt.llvmPackages.compiler-rt-no-libc
Running phase: buildPhase
build flags: -j16
ninja: no work to do.
Running phase: installPhase
install flags: -j16 install
[0/1] Install the project...
-- Install configuration: "Release"
Running phase: fixupPhase
find: '/nix/store/iglb2p5giswgimfl6ddvfq9lbz4611bl-compiler-rt-aarch64-unknown-linux-android-21.1.1-dev': No such file or directory
error: builder for '/nix/store/l471h12isr6j8gg0zk1m1dka3k8ggma5-compiler-rt-aarch64-unknown-linux-android-21.1.1.drv' failed to produce output path for output 'out' at '/nix/store/l471h12isr6j8gg0zk1m1dka3k8ggma5-compiler-rt-aarch64-unknown-linux-android-21.1.1.drv.chroot/root/nix/store/ydpxjdsbb59dkjcn36ij3w6ibgl72m11-compiler-rt-aarch64-unknown-linux-android-21.1.1'
```
