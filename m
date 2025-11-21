From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.wasi32.buildPackages.rustc
Date: Fri, 21 Nov 2025 10:08:10 +0000
Message-ID: <463589.c3562312340@nixpkgs.nixlore.dev>
In-Reply-To: <463589@nixpkgs.nixlore.dev>
References: <463589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463589#issuecomment-3562312340
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through the rustc repo, we need a WASM sysroot:
https://github.com/rust-lang/rust/blob/e22dab387f6b4f6a87dfc54ac2f6013dddb41e68/src/bootstrap/src/lib.rs#L1429-L1441
https://github.com/rust-lang/rust/blob/e22dab387f6b4f6a87dfc54ac2f6013dddb41e68/src/bootstrap/src/core/build_steps/compile.rs#L441

This is mostly what wasi-libc already gives us, but not in the correct directory layout.

Firefox/thunderbird seem to be constructing this sysroot manually:
https://github.com/NixOS/nixpkgs/blob/a99e109b4a4b0af18351d1a52dfcc1057b8b1681/pkgs/build-support/build-mozilla-mach/default.nix#L240-L248
