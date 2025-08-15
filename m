From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: patchelf may break libraries when used with separateDebugInfo
Date: Fri, 15 Aug 2025 23:19:38 +0000
Message-ID: <434101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434101
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've observed at least one library patched by `autoAddDriverRunpath` in a derivation with `separateDebugInfo` set have missing symbols.

I was able to fix `autoAddDriverRunpath` by adding `patchelfUnstable` to a package's `nativeBuildInputs`, but that's not desirable.[^1]

I added a `--debug` argument to `autoAddDriverRunpath`'s `patchelf` calls to get a better idea of what was happening. Here's a snippet of the output using the `stdenv`-provided `patchelf`:

```console
needed space is 3608
rewriting section '.dynstr' from offset 0xed0 (size 778) to offset 0x5000 (size 1008)
rewriting section '.note.gnu.build-id' from offset 0x2d8 (size 36) to offset 0x53f0 (size 36)
rewriting section '.note.gnu.property' from offset 0x2a8 (size 48) to offset 0x5418 (size 48)
rewriting section '.nv_fatbin' from offset 0x300 (size 2512) to offset 0x5448 (size 2512)
rewriting symbol table section 3
```

and here's the same section of output when using `patchelfUnstable`:

```console
needed space is 3712
allocating new PT_LOAD segment
rewriting pht from offset 0x40 to offset 0x5000 (size 848)
rewriting sht from offset 0x4158 to offset 0x5350 (size 1856)
rewriting section '.dynstr' from offset 0xed0 (size 778) to offset 0x5a90 (size 1008)
rewriting symbol table section 6
```

I believe the library produced under `patchelfUnstable` works because it does not rewrite `.nv_fatbin`, but that requires further investigation.

I don't know that this breakage is limited to just packages built with `separateDebugInfo`, but the breakage I observed occurred *only* when it was enabled.

[^1]: The only reason adding `patchelfUnstable` solves anything is because the `addDriverRunpath` setup hook doesn't declare a dependency on `patchelf` (https://github.com/NixOS/nixpkgs/blob/f7e150f4cd4fbb8c8382213aa99552289ec14ed4/pkgs/by-name/ad/addDriverRunpath/setup-hook.sh#L26 isn't substituted and the nix expression doesn't require it but arguably should) and the `patchelf` provided by the `stdenv` has lower priority in the `PATH` by virtue of coming later (I believe it's included through `extraNativeBuildInputs` https://github.com/NixOS/nixpkgs/blob/f7e150f4cd4fbb8c8382213aa99552289ec14ed4/pkgs/stdenv/generic/default.nix#L70 and ours is included earlier in the `PATH` https://github.com/NixOS/nixpkgs/blob/a650b5d0de99158323597f048667c4d914243224/pkgs/stdenv/generic/setup.sh#L807).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434101
