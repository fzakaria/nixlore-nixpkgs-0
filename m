From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Mon, 06 Apr 2026 19:33:31 +0000
Message-ID: <489526.c4194544461@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-4194544461
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm grateful for the agreement and positive words.

Last Tuesday, I was unfortunately too eager to wait for the deno build to finish. The update to 2.7.4 and librusty 146.1.0 broke, because a new deno test that checks for the temporal api failed, as I turned it off. After investigating, I fixed the enablement of the temporal api by adding `RUSTC_BOOTSTRAP = 1` to the environment variables. I didn't find another way to avoid the `-z` rust compiler flags. This leads to a working deno 2.7.4.
Except that I later found that this breaks darwin builds. With a small patch removing a weak linking property on a unstable, internal rustc function, which is safe according to chromium people, we can fix that.

Then I moved to rebase it onto master with deno 2.7.9 and librusty_v8 147.0.0. This requires patches to remove two new clang compiler flags. And it also required changes for the simdutf base64 change you linked.

Finally, I removed the stupid include paths by instead adding the right packages to nativeBuildInputs.

With this, we are well sitting to merge. I can squash all the commits again if you are finished reviewing.

During investigating all these errors, I learned that [Alpine](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/community/deno/APKBUILD#L125) and [Arch](https://gitlab.archlinux.org/archlinux/packaging/packages/deno/-/blob/main/PKGBUILD?ref_type=heads#L50) also build from source, and they partially de-vendor libcxx, libffi, zlib and zstd. Currently, I currently do nothing of this sort. It might even ease, but also complicate stuff.
