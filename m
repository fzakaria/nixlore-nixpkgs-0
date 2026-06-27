From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 08:28:12 +0000
Message-ID: <535825.rc3485672896@nixpkgs.nixlore.dev>
In-Reply-To: <535825.rc3485501076@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev> <535825.rc3485501076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#discussion_r3485672896
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix

I still don't understand this code so I asked Claude again since it has all the context and seems confident:

The answer is **Nix's lazy evaluation**. The original code never actually ran that line. Let me show the full chain:

### Before any of our changes

`build.nix` had:
```nix
# ignored
features ? null,
```
…and `features` was never referenced anywhere else in the function body. No `inherit features` in `passthru`, nothing.

`kernel.nix` apply had:
```nix
kernel = super.kernel.override (originalArgs: {
    kernelPatches = ...;
    features = lib.recursiveUpdate super.kernel.features features;  -- ①
});
```
In Nix, `kernel.override(f)` calls `f(originalArgs)` to produce a new argument set, then passes that set to `build.nix`. So ① IS evaluated — `lib.recursiveUpdate super.kernel.features features` does get computed and the result is passed as the `features` argument to `build.nix`.

**But then nothing inside `build.nix` ever reads `features`.** Nix is lazy: a function parameter bound to a value is only forced (actually computed) when something in the function body demands it. Since `features` was completely unused, its value — the result of `lib.recursiveUpdate super.kernel.features features`, including the potentially-throwing `super.kernel.features` attribute access — was **never evaluated at all**. It was just a thunk that silently got garbage-collected.
```
override() called
  → f(originalArgs) runs
    → features = lib.recursiveUpdate super.kernel.features features
               ↑ thunk created, NOT yet evaluated
  → build.nix receives features = <thunk>
    → build.nix never touches `features`
      → thunk is never forced
        → super.kernel.features is never accessed
          → no "missing attribute" error
            → features stays absent from passthru
```
So the original code "worked" only because it was **dead code**. The `features` line in the apply function existed to support `buildLinux` kernels (where `generic.nix` re-runs entirely on override and adds features back via its own `overrideAttrs`), but for `linuxManualConfig` kernels it was always a no-op, and it silently stayed that way because Nix never needed to evaluate it.

The moment we added `inherit features;` to `build.nix`'s `passthru`, the thunk got forced — because computing the passthru attrset requires knowing the value of `features` — and suddenly `super.kernel.features` was actually evaluated for the first time, exposing the latent issue.
