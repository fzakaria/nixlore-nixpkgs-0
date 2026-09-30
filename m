From: "KapJI" <KapJI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eternal-terminal
Date: Wed, 30 Sep 2026 21:13:31 +0000
Message-ID: <568705.c5919839272@nixpkgs.nixlore.dev>
In-Reply-To: <568705@nixpkgs.nixlore.dev>
References: <568705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568705#issuecomment-5919839272
X-GitHub-Login: KapJI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for two separate reasons, both of which can be worked around from an overlay. With the patch below it builds on x86_64-linux, aarch64-linux and aarch64-darwin:

1. abseil 20260817 needs C++20 (`std::partial_ordering`), but ET 7.0.0 pins `CMAKE_CXX_STANDARD 17`.
2. Under C++20, the bundled `external_imported/ThreadPool/ThreadPool.h` uses `std::result_of`, which C++20 removed. libstdc++ still ships it, but libc++ does not, so darwin fails even after the standard bump.
```nix
eternal-terminal = prev.eternal-terminal.overrideAttrs (o: {
  postPatch = (o.postPatch or "") + ''
    substituteInPlace CMakeLists.txt \
      --replace-fail "CMAKE_CXX_STANDARD 17" "CMAKE_CXX_STANDARD 20"
    substituteInPlace external_imported/ThreadPool/ThreadPool.h \
      --replace-fail "std::result_of<F(Args...)>" "std::invoke_result<F, Args...>"
  '';
});
```
Disclosure: this diagnosis and workaround were produced with Claude Code (Claude Opus 5.5). I reviewed them and verified the builds on all three platforms on my own machines.
