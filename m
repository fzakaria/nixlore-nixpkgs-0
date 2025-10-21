From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Tue, 21 Oct 2025 11:15:49 +0000
Message-ID: <450190.c3426044917@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3426044917
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would help if I refer back to your original issue:

> FlashMLA expects CUTLASS v3.9.0

Which version of FlashMLA were you referring to?

> but [v4.0.0 is presented](https://github.com/NixOS/nixpkgs/blob/c9b6fb798541223bbb396d287d16f43520250518/pkgs/development/python-modules/vllm/default.nix#L104)

That version is specified upstream for vLLM's  v0.11.0 release: [`CUTLASS_REVISION "v4.0.0"`](https://github.com/vllm-project/vllm/blob/v0.11.0/CMakeLists.txt#L273)

> I provided CUTLASS v3.9.0 to FlashMLA and successfully built it locally.

That may well have resolved some other issue seen before https://github.com/NixOS/nixpkgs/pull/448965, but we generally want to be working from the `HEAD`.

To clear up any mutual confusion, please run and share logs from
```bash
nix-build --pure https://github.com/NixOS/nixpkgs/archive/5e2a59a5b1a82f89f2c7e598302a9cacebb72a67.tar.gz --arg config '{ allowUnfree = true; cudaSupport = true; }' --attr python313Packages.vllm
```
5e2a59a5b1a82f89f2c7e598302a9cacebb72a67 being the latest commit hash of the `nixos-unstable` branch as of writing:
```console
[daniel@laptop:~/Source/nixpkgs]$ git fetch upstream

[daniel@laptop:~/Source/nixpkgs]$ git show upstream/nixos-unstable
commit 5e2a59a5b1a82f89f2c7e598302a9cacebb72a67 (upstream/nixos-unstable)
Merge: c6b3012fc946 1820223fa7ea
Author: jade <software@lfcode.ca>
Date:   Sun Oct 19 12:55:10 2025 +0000

    lixPackageSets.git: 2.94.0-pre-20251010_53d172a30838 -> 2.94.0-pre-20251018_6e2edbff930d (#453197)
```
Edit: used `nixos-unstable` branch instead of `master` (should have more pre-compiled from caches) and [my last fix has reached the branch](https://nixpkgs-tracker.ocfox.me/?pr=453051)
