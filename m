From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Thu, 12 Mar 2026 14:30:11 +0000
Message-ID: <498033.c4047220840@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4047220840
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_A review from GPT-5.4_

I tested this on Linux with `.NET 10` and an actual `net10.0-android` smoke app, and I think there are still a couple of issues before this is ready.

1. Major: `sdk.withWorkloads` workloads don't work with normal direct use of the wrapped SDK.

   The implementation builds a separate `workloadPackRoot` in [`with-workloads.nix`](https://github.com/NixOS/nixpkgs/blob/02689b06cecd3bff22c62e1854ba7699ca9205b6/pkgs/development/compilers/dotnet/with-workloads.nix#L137-L146), but the final SDK image only merges `sdk.unwrapped` and `workloadMetadata` in [`with-workloads.nix`](https://github.com/NixOS/nixpkgs/blob/02689b06cecd3bff22c62e1854ba7699ca9205b6/pkgs/development/compilers/dotnet/with-workloads.nix#L178-L193). The packs are then exposed only through the setup hook wiring in [`wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/02689b06cecd3bff22c62e1854ba7699ca9205b6/pkgs/development/compilers/dotnet/wrapper.nix#L42-L54) and [`dotnet-workload-hook.sh`](https://github.com/NixOS/nixpkgs/blob/02689b06cecd3bff22c62e1854ba7699ca9205b6/pkgs/development/compilers/dotnet/dotnet-workload-hook.sh#L1-L9).

   In practice that means the package works when it is injected into a Nix build environment that sources setup hooks, but not when the wrapped SDK is used directly.

   I built `sdk_10_0.withWorkloads ["android"]` from this branch and ran `dotnet restore` against a real `net10.0-android` smoke project. With only `DOTNET_ROOT` set, restore failed with `NETSDK1147` even though `dotnet workload list` reported `android` as installed. The exact same restore, and a subsequent `dotnet build`, succeeded immediately once I manually exported:

   ```bash
   DOTNETSDK_WORKLOAD_PACK_ROOTS=/nix/store/...-dotnet-workload-packs-10.0/share/dotnet
   ```
   I also verified that the packaged Android `llc` binaries in that pack root run correctly on NixOS, so the pack contents themselves look fine. The problem is that the runtime wrapper never exposes them for normal interactive use.

2. Minor: `dotnet workload list` prints a warning about workloads verification

   The metadata synthesis in [`with-workloads.nix`](https://github.com/NixOS/nixpkgs/blob/02689b06cecd3bff22c62e1854ba7699ca9205b6/pkgs/development/compilers/dotnet/with-workloads.nix#L148-L170) appears to create only `metadata/workloads/<band>/InstalledWorkloads/*`. On the resulting SDK, `dotnet workload list` does show `android`, but it also prints:

   > An issue was encountered verifying workloads. For more information, run "dotnet workload update".

3. The test coverage would not catch issue 1 because  `mkDotnetTest` injects the SDK through `buildInputs` in [`wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/02689b06cecd3bff22c62e1854ba7699ca9205b6/pkgs/development/compilers/dotnet/wrapper.nix#L113-L118), which means setup hooks are sourced, and the new workload-specific coverage is the `wasm` test added in [`wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/02689b06cecd3bff22c62e1854ba7699ca9205b6/pkgs/development/compilers/dotnet/wrapper.nix#L314-L340).

   That only exercises workload resolution inside a Nix build sandbox, not the direct `sdk.withWorkloads` invocation path that users will hit from `nix shell`, `environment.systemPackages`, or a plain `$sdk/bin/dotnet`.
