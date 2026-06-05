From: "fabianbuettner" <fabianbuettner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pihole-ftl: aarch64 build (GCC 15) segfaults in bundled SQLite (unixShmLock / WAL)
Date: Fri, 05 Jun 2026 17:21:31 +0000
Message-ID: <526286.c4633863958@nixpkgs.nixlore.dev>
In-Reply-To: <526286@nixpkgs.nixlore.dev>
References: <526286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526286#issuecomment-4633863958
X-GitHub-Login: fabianbuettner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Different workaround is to use LLVM's lld as linker like this:
```
services.pihole-ftl.package = pkgs.pihole-ftl.overrideAttrs (old: {
  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
    pkgs.lld
    pkgs.autoPatchelfHook
  ];
  NIX_CFLAGS_LINK = (old.NIX_CFLAGS_LINK or "")
    + " -fuse-ld=lld -Wl,--fix-cortex-a53-843419";
})
```
