From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sping: init at 1.6.0
Date: Sat, 17 Oct 2026 17:39:26 +0000
Message-ID: <569222.c6237829915@nixpkgs.nixlore.dev>
In-Reply-To: <569222@nixpkgs.nixlore.dev>
References: <569222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222#issuecomment-6237829915
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheeeng Thanks again for the earlier aarch64-darwin run. Following the review, the head is now 2352d410e: 
instead of skipping `loopback_source_is_on_the_loopback_interface`, the recipe now points `/sbin/ifconfig` at the one from `darwin.network_cmds` in `postPatch`.

It builds and passes its tests on x86_64-linux. Could you run `nixpkgs-review pr 569222` on aarch64-darwin again when you have a moment?

Thanks!

Update: 
I built this head on aarch64-darwin myself (Apple silicon, macOS 26.6.2, Nix 2.35.3, `sandbox = relaxed`). 
The check phase passed: 175 unit tests and 28 integration tests. As a control, the same build without the `postPatch` fails `loopback_source_is_on_the_loopback_interface` with `no interface for
  127.0.0.1`, so the substitution is what makes the test pass in the sandbox. The PR description is updated
  accordingly.
