From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 23 Jul 2025 20:13:33 +0000
Message-ID: <426401.c3110003723@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3110003723
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 ~~given the fast moving nature of the *arrow-cpp* Nix package, does it sound reasonable to use the [bundled *arrow* provided by upstream](https://github.com/NixOS/nixpkgs/blob/92c2e04a475523e723c67ef872d8037379073681/pkgs/tools/filesystems/ceph/default.nix#L543) (version 17 at time of writing I think)?~~ (Side note: I thought to check what [the AUR ceph package does](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ceph#n336) does, and it seems it just disables parquet/arrow entirely)

*Edit*: draft PR linked below, still running the tests.

*Update*: either I'm being extremely inept right now, or the bundled arrow version actually:

- hardcodes to bundle xsimd at all times (which I *substituteInPlace*'d away)
- is incompatible with the nixpkgs version of re2 (or its abseil dependency) on basis of "C++ versions less than C++17 are not supported."

So using the bundled arrow would imply other pains.
