From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncps
Date: Sat, 24 Oct 2026 18:05:24 +0000
Message-ID: <574569.c6387696019@nixpkgs.nixlore.dev>
In-Reply-To: <574569@nixpkgs.nixlore.dev>
References: <574569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574569#issuecomment-6387696019
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking. Since Hydra and the nix-community aarch64 builder both build it, the original backoff test failure is fixed. The failure on your RPi5 is something else, and specific to your machine:

```
FATAL: ThreadSanitizer: unsupported VMA range
FATAL: Found 47 - Supported 48
```

The package runs its tests with `-race`. Go's race detector on linux/arm64 only works with a 48-bit virtual address space, and your Pi's kernel is configured for 47 bits. The race runtime aborts when the first test binary starts, before any ncps test runs, so this isn't a bug in ncps. Any Go package tested with `-race` would fail the same way on that kernel.

Until the packaging changes, this overlay turns off race checking just for your build:

```nix
final: prev: {
  ncps = prev.ncps.overrideAttrs (old: {
    checkFlags = prev.lib.remove "-race" (old.checkFlags or [ ]);
  });
}
```

If you'd rather skip the tests completely on that machine, `doCheck = false;` inside the same `overrideAttrs` also works. Either way you'll be building it locally, because the result won't match the cached binary.

Could you confirm whether that builds for you?
