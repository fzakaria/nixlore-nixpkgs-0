From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gcc checksum fixes
Date: Wed, 28 Oct 2026 03:04:44 +0000
Message-ID: <553534.r5677274056@nixpkgs.nixlore.dev>
In-Reply-To: <553534@nixpkgs.nixlore.dev>
References: <553534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553534#pullrequestreview-5677274056
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is correct. Regardless of whether two versions of bash should be built at this time, I believe `runtimeShell` is the correct thing to be used here. The main problem with using `stdenv.shell` is that (I believe) this is a shell that runs on the `buildPlatform`, not the `hostPlatform`, while `runtimeShell` runs on the latter.

This means that this could cause breakages while cross compiling, especially `pkgs.pkgsCross.aarch64-multiplatform.gcc`, which is build in `x86_64-linux` (most commonly, depending on what devices you use), but built to run on `aarch64-linux`, so if we reference `stdenv.shell`, we'd be trying to use a x86_64 binary bash anytime someone calls this checksum function.

Have you tested this cross compilation? This is the main thing I'm worried about with this PR. Otherwise, it looks good. If this does break cross compilation, maybe it should be more of a question of what differs in these two versions of bash. Accessing `stdenv.__bootPackages` should allow you to crawl up the chain to reach the nix derivations supplying these builds, and if there's no cross compilation, it might be good to inspect the derivations of each to see what is actually different, and why these two copies are build separately.
