From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64-darwin: dotnet-sdk 8.0.419 aborts in ICU during `dotnet --info` (breaks wrapped installCheck)
Date: Sun, 22 Mar 2026 14:23:01 +0000
Message-ID: <502224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502224
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`dotnet-sdk 8.0.419` crashes with `Abort trap: 6` on `aarch64-darwin` (macOS 26.4) when running `dotnet --info`. This breaks the `installCheckPhase` of `dotnet-sdk-wrapped`, which runs `HOME=$(mktemp -d) $out/bin/dotnet --info`.

The crash occurs in ICU's locale initialization. Setting `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1` bypasses ICU and allows `dotnet --info` to complete successfully — this is a workaround, not a fix.

This appears distinct from #294088, which maintainers have scoped to Rosetta/x86_64-darwin hang behavior.

## Steps To Reproduce

On aarch64-darwin (macOS 26.4), building `dotnetCorePackages.sdk_8_0` (which produces `dotnet-sdk-wrapped-8.0.419`) from source triggers the failure during `installCheckPhase`. This assumes the package is not already present in the local store.
```bash
nix build github:NixOS/nixpkgs/9cf7092bdd60#dotnetCorePackages.sdk_8_0 --no-substitute
```
The crash also reproduces outside the Nix build sandbox using the nix-packaged SDK directly:
```bash
# Fails with exit 134 (SIGABRT)
nix shell github:NixOS/nixpkgs/9cf7092bdd60#dotnetCorePackages.sdk_8_0 --command sh -c 'HOME=$(mktemp -d) dotnet --info'

# Succeeds when ICU is bypassed (workaround, not a fix)
nix shell github:NixOS/nixpkgs/9cf7092bdd60#dotnetCorePackages.sdk_8_0 --command sh -c 'DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 HOME=$(mktemp -d) dotnet --info'
```
## Build log
```
Running phase: installCheckPhase
.NET SDK:
 Version:           8.0.419
 Commit:            dd994f60cd
/nix/store/.../stdenv-darwin/setup: line 1774: 16561 Abort trap: 6   HOME=$(mktemp -d) $out/bin/dotnet --info
```
## Crash analysis

The macOS crash report shows the faulting thread aborting inside ICU:
```
abort()
  <- icu::Locale::Payload::move(icu::Locale::Payload&&)
    <- icu::Locale::Locale(icu::Locale&&)
      <- icu::number::UnlocalizedNumberFormatter(...)
        <- icu::number::impl::NumberPropertyMapper::create(...)
          <- icu::DecimalFormat::touch(...)
            <- icu::DecimalFormat::DecimalFormat(...)
              <- icu::NumberFormat::makeInstance(...)
                <- unum_open
                  <- GetLocaleInfoDecimalFormatSymbol
                    <- GlobalizationNative_GetLocaleInfoString
```
`DYLD_PRINT_LIBRARIES=1` output shows both the system ICU and the Nix-packaged ICU (76) are loaded into the process:
```
/usr/lib/libicucore.A.dylib                          (system)
/nix/store/.../ICU-76104.4/lib/libicucore.A.dylib    (nix)
/nix/store/.../ICU-76104.4/lib/libicuuc.76.1.dylib   (nix)
/nix/store/.../ICU-76104.4/lib/libicudata.76.1.dylib (nix)
/nix/store/.../ICU-76104.4/lib/libicui18n.76.1.dylib (nix)
```
Both system and Nix ICU libraries are present in the process. It is unclear whether that mixed loading is causal, but it seems relevant.

## Impact

This can break downstream source builds that need .NET SDK 8 on `aarch64-darwin`. Observed downstream failure: `prowlarr`.

## System information

- System: `aarch64-darwin`
- macOS: 26.4 (25E241) — Darwin 25.4.0
- Nixpkgs: unstable, revision `9cf7092bdd60` (`26.05pre964972`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502224
