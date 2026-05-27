From: "kim0" <kim0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 6.25.0 -> 6.26.0, make parametrizable
Date: Wed, 27 May 2026 14:48:10 +0000
Message-ID: <520348.r4373361887@nixpkgs.nixlore.dev>
In-Reply-To: <520348@nixpkgs.nixlore.dev>
References: <520348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520348#pullrequestreview-4373361887
X-GitHub-Login: kim0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this, @NIKDISSV-Forever — and welcome! Nice first contribution: the version bump is clean and the parametrization is well done. The `buildInputs` gating, the `withTls = false` → `xmrig-notls` install handling, and the `enableMsr` gating of both the `Msr_linux.cpp` substitution and `WITH_MSR` all look correct.

A couple of things before this can go in:

### 1. Please drop `enableLibcpuid`

`WITH_LIBCPUID` isn't a real xmrig option at v6.26.0 — it's not among the `option(...)` declarations in `CMakeLists.txt`, there are no references to it anywhere under `CMakeLists.txt` / `cmake/*.cmake`, and there's no libcpuid in the source tree. So `-DWITH_LIBCPUID=...` is silently ignored (CMake reports it under *"Manually-specified variables were not used by the project"*). Since the knob does nothing, please remove both the `enableLibcpuid ? true` argument and its `(lib.cmakeBool "WITH_LIBCPUID" enableLibcpuid)` line.

### 2. `enableSecureJit` (minor)

Upstream forces this on for Apple ARM regardless (`cmake/os.cmake`: `if (XMRIG_ARM) set(WITH_SECURE_JIT ON)`), so `enableSecureJit = false` can't actually disable it on `aarch64-darwin`. Either drop the knob or add a brief comment noting it only mirrors the upstream default.

### 3. Please confirm a `withTls = false` build

`nixpkgs-review` covered the defaults, but the TLS-off path changes both the dependency set and the installed binary name and wasn't exercised:

```bash
nix-build -A xmrig
nix-build -E 'with import ./. { }; xmrig.override { withTls = false; }'
```

Thanks again!
