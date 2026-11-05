From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: add libstdc++ runtime dependency
Date: Thu, 05 Nov 2026 13:21:00 +0000
Message-ID: <581856.c6659053742@nixpkgs.nixlore.dev>
In-Reply-To: <581856@nixpkgs.nixlore.dev>
References: <581856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581856#issuecomment-6659053742
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this change on `x86_64-linux` and ran into an issue caused by a known bug in `patchelf 0.19.2`.

When running `patchelf --add-needed libstdc++.so.6`, the first `PT_LOAD` segment expands and overlaps into the next segment (`0x1fe000 + 0x10730 = 0x20e730`, while the next segment starts at `0x1ff2c8`). Binaries produced by `bun build --compile` inherit this invalid segment layout, causing tools that validate ELF structure (such as `formatelf`) to fail:
```
constraint violated: PT_LOAD segments overlap in memory
```

This bug was fixed in `patchelf 0.19.3` via https://github.com/NixOS/patchelf/pull/672.

I verified that under `patchelf 0.19.3`:
1. The segment overlap is resolved.
2. `bun build --compile` produces a valid ELF that passes `formatelf`.
3. Native `.node` modules requiring `libstdc++.so.6` load cleanly with `LD_LIBRARY_PATH` unset.

Perhaps wait for https://github.com/NixOS/nixpkgs/pull/582116 to be merged.
