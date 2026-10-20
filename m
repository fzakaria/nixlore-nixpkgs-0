From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Tue, 20 Oct 2026 12:01:02 +0000
Message-ID: <575988.c6290361480@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#issuecomment-6290361480
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, so glad to see this upstreamed! I've been using a derivative of @Mop-u's quartus-prime-pro derivation for several weeks, and I can attest that it's working great.

Some slightly "controversial" (orthogonal) changes that I would like to see upstreamed:
- The build does not work when using a binfmt handler (QEMU, Rosetta2) to execute `unstick` because emulators cannot handle seccomp BPF (this limitation is [acknowledged](https://github.com/NixOS/nixpkgs/pull/575988/changes#diff-eb80ffc11dedde4e65a6ff58db9d63f1596f5bf5002bb0a6718e7c90c6a7ae30R89-R91) in the derivation).
However, I do not believe that the proposed solution of `quartus-prime-lite.override { inherit (import <nixpkgs> { system = "aarch64-linux"; }) unstick; }` is good, as this changes the output hash of quartus leading to cache busting and downstream hash mismatches in derivations that rely on quartus (unless you're using ca-derivations).
I think that instead the derivation should unconditionally include `pkgsCross.aarch64-multiplatform.pkgsStatic.unstick` and every call to unstick will first try the x86 native version, and fall back to the aarch64 version if that fails (imo the fallback behavior is preferable to some evil hack that subverts the nix sandbox in order to learn what architecture the builder is).
The transitive closure of `unstick` is quite small, so the impact on closure size is not too bad.
- I would like the maintainers to re-evaluate inclusion of https://github.com/NixOS/nixpkgs/pull/539724 (binary patch for a vendored library to replace an instruction that rosetta-linux TRAPs on).
This is _absolutely_ a hack to get around a deficiency in Apple's implementation of an x86 emulator, but nevertheless there is really no other way for Apple virtfw users to run quartus under emulation (the performance difference between qemu-user and rosetta-linux is night and day).
Of course, downstream users can trivially add this with an override (at the expense of losing hydra caching), but that also means they need to encounter this error, find one of the discussions online that have the answer to this specific footgun...

I have been using my own Quartus derivation with the above changes and I'm perfectly fine continuing to do so, but it would be nice if quartus "just worked" for apple silicon users.
Before I open a PR I'd like to get a vibe check from the quartus maintainers.
