From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Thu, 25 Dec 2025 19:04:25 +0000
Message-ID: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Apache Traffic Server](https://trafficserver.apache.org) 10.x as `trafficserver10`, the current major version of the HTTP caching proxy.

> ### Update — now on 10.2.1
>
> - **Bumped to [10.2.1](https://github.com/apache/trafficserver/releases/tag/10.2.1)**, a security maintenance release (CVE-2025-55702 and further fixes since 10.2.0). 10.2.x links **only PCRE2**.
> - 10.2.1 includes the libatomic CAS fallback (apache/trafficserver#13571), so that backport is dropped; one small riscv64 patch remains.
> - Review feedback: `lib.optionals`, `versionCheckHook` (`meta.mainProgram = "traffic_server"`), and the `traffic_via` check moved to `passthru.tests.traffic-via`.
> - **aarch64-darwin now builds:** cjose is enabled on glibc only (see [Platform support](#platform-support)).
> - Re-tested natively on x86_64-linux, aarch64-linux (Raspberry Pi 5) and aarch64-darwin (Apple M5). riscv64 cross-compiles; a native build on the BPI-F3 is running.

It is a **separate package** from the existing `trafficserver` (v9.x), because v10 has breaking changes:

| Aspect | v9 (`trafficserver`) | v10 (`trafficserver10`) |
|--------|---------------------|------------------------|
| Build system | autotools | CMake + Ninja |
| PCRE | PCRE1 | **PCRE2 only** |
| `tspush` utility | Present | Removed |
| Default configs | `$out/etc/` | `$out/share/trafficserver/` |

The existing NixOS module (`services.trafficserver`) is unchanged and still uses `pkgs.trafficserver` (v9). Wiring v10 into the module is left for a follow-up.

### Features enabled by default

All optional features except MaxmindDB are enabled. Upstream's CMake auto-detects them from `buildInputs`:

- **Brotli**: compression (`compress.so`)
- **LuaJIT**: Lua scripting (`tslua.so`). Gated on `lib.meta.availableOn`, so it is off on platforms without LuaJIT (e.g. riscv64)
- **Hiredis**: Redis support
- **ImageMagick**: image transforms (`webp_transform.so`)
- **Jansson**: JSON handling
- **KyotoCabinet**: key-value storage
- **Cjose**: URI signing / JWT (`uri_signing.so`). glibc only: the plugin needs `hsearch_r` and `re_compile_pattern`
- **WCCP**: Web Cache Communication Protocol

MaxmindDB (GeoIP) is off by default because it needs separate database files. All of these can be toggled with `.override`:

```nix
trafficserver10.override {
  withMaxmindDB = true;
  withBrotli = false;
}
```

### Package structure

```
$out/
├── bin/                      # traffic_server, traffic_ctl, traffic_top, etc.
├── lib/                      # shared libraries
├── libexec/                  # plugins (.so)
├── include/                  # development headers
└── share/trafficserver/      # default config files
```

Default configs are moved from `etc/` to `share/trafficserver/` because the store is read-only; a module copies them to `/etc/trafficserver/`.

### Platform support

Each native platform was tested with a reverse-proxy smoke test: ATS proxied a local origin, served the second fetch as a fresh RAM cache hit (Via `[cRs f ]`), then answered 8 concurrent clients × 500 requests, all 200, without further origin fetches.

| Arch | Result | How |
|------|--------|-----|
| **x86_64-linux** | ✅ builds, version check and `passthru.tests` pass, proxies and caches traffic | native |
| **aarch64-linux** | ✅ builds, version check and `passthru.tests` pass, proxies and caches traffic | native on real hardware (Raspberry Pi 5, Cortex-A76) |
| **aarch64-darwin** | ✅ builds, version check and `passthru.tests` pass, proxies and caches traffic | native (Apple M5 Pro) |
| **riscv64-linux** | ✅ cross-compiles (`pkgsCross.riscv64.trafficserver10`, all 64 plugins); ⏳ native build on a Banana Pi BPI-F3 (SpacemiT K1) in progress | 10.2.0 with the equivalent riscv64 patches was built natively and smoke-tested on the BPI-F3 |

**riscv64:** `src/iocore/eventsystem/UnixEventProcessor.cc` has a hard-coded list of architectures whose stack grows down, and errors on anything else. `riscv-stack-growth-direction.patch` adds `__riscv`, whose stack also grows down. It is not fixed upstream yet. The freelist's 128-bit CAS falls back to libatomic on riscv64 since 10.2.1 (apache/trafficserver#13571); x86_64 and aarch64 keep the inline CAS.

**Darwin:** the `uri_signing` plugin uses glibc's `hsearch_r` and `re_compile_pattern`, so it fails to build on Darwin. cjose is only used by that plugin, so `withCjose` defaults to `stdenv.hostPlatform.libc == "glibc"`.

### Build verification

```console
$ ldd result/bin/traffic_server | grep -i pcre
libpcre2-8.so.0 => .../lib/libpcre2-8.so.0

$ ldd result/libexec/tslua.so | grep lua
libluajit-5.1.so.2 => .../lib/libluajit-5.1.so.2

$ ldd result/libexec/compress.so | grep brotli
libbrotlienc.so.1 => .../lib/libbrotlienc.so.1
```

## Things done

- Built on platform:

  - [x] x86_64-linux

  - [x] aarch64-linux

  - [ ] x86_64-darwin

  - [x] aarch64-darwin

- Tested, as applicable:

  - [ ] [NixOS tests] in [nixos/tests].

  - [x] [Package tests] at `passthru.tests`.

  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `traffic_server --version` (`versionCheckHook`) ✓ (x86_64-linux, aarch64-linux, aarch64-darwin)
  - `traffic_via` header parsing (`passthru.tests.traffic-via`) ✓ (same)
  - reverse-proxy + cache smoke test ✓ (x86_64-linux, aarch64-linux on a Pi 5, aarch64-darwin on an M5)

- Nixpkgs Release Notes

  - [ ] Package update: when the change is major or breaking.

- NixOS Release Notes

  - [ ] Module addition: when adding a new NixOS module.

  - [ ] Module update: when the change is significant.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Links

- **Homepage:** https://trafficserver.apache.org
- **Release:** https://github.com/apache/trafficserver/releases/tag/10.2.1
- **riscv64 CAS fix:** https://github.com/apache/trafficserver/pull/13571
- **License:** Apache-2.0

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474177
base-commit: cf0cf5469f49c121b8121c0e3c12ca751b777dd8
