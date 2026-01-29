From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `kernelModuleMakeFlags` breaks use of `NIX_CFLAGS_COMPILE`
Date: Thu, 29 Jan 2026 01:34:30 +0000
Message-ID: <484935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484935
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With e9b2edb4916328647571aee01b2a83c02e585df5, part of #402198, the `CC` variable in `kernelModuleMakeFlags` was forced to the unwrapped variant of the compiler.

 - https://github.com/NixOS/nixpkgs/blame/f86e9fe549f551d6bb738a1d01efa7d61b2da3e7/pkgs/os-specific/linux/kernel/common-flags.nix#L10-L11

This breaks usage of `NIX_CFLAGS_COMPILE` when using `kernelModuleMakeFlags`.

This may have *weird* consequences for more complicated builds that would include a C++ compiler, as `CXX` comes from the `-wrapped` compiler still (see #484933 for an example, though no weirdness was observed AFAICT).

I'm pretty sure replacing `CC` in that way is likely a breakage in our "contract" of how the compilers are used withing Nixpkgs. Though I don't truly know what the stance here would be.

cc @RossComputerGuy, author of the PR. cc @blitz, original author of the commit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484935
