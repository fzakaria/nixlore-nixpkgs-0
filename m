From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sping: init at 1.6.0
Date: Wed, 14 Oct 2026 09:51:44 +0000
Message-ID: <569222.c6165636971@nixpkgs.nixlore.dev>
In-Reply-To: <569222@nixpkgs.nixlore.dev>
References: <569222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222#issuecomment-6165636971
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sheeeng thanks for running nixpkgs-review!

On aarch64-darwin, 2 unit tests failed solely due to the Nix build sandbox:

`backends::tcp::tests::listening_port_connects_and_closed_port_refuses` binds a TCP listener to 127.0.0.1, an action the Darwin sandbox denies ("Operation not permitted" error) unless the derivation sets `__darwinAllowLocalNetworking`.

`context::iface::tests::loopback_source_is_on_the_loopback_interface` reads interfaces via `/sbin/ifconfig`, which fails inside the sandbox.

Both tests pass on macOS outside the sandbox. Link: Upstream CI for tag v1.6.0, `macos-latest` job, 175 unit tests and 28 integration tests: https://github.com/LambdaBytes/sping/actions/runs/38388785028

The force-pushed commit (bb6ef3057) sets `__darwinAllowLocalNetworking = true` and skips that second test only on Darwin (using `checkFlags` with `lib.optionals` and `stdenv.hostPlatform.isDarwin`). It has been rebuilt and tested on x86_64-linux with the sandbox enabled.

I don't have a Darwin build system available.. could you run nixpkgs-review again when you have a moment?

Thanks a lot!
