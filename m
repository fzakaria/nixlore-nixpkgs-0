From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oxicloud: binary is non-portable: `target-cpu=native` breaks the binary-cache contract
Date: Fri, 05 Jun 2026 17:25:36 +0000
Message-ID: <528502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528502
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `oxicloud` package is compiled with `-C target-cpu=native`, which makes the
resulting binary non-portable: it is built for the exact microarchitecture of
the build host. This violates the Nixpkgs assumption that a derivation output is
portable across any machine that consumes it (the binary cache, remote builders,
or any deploy where the build host differs from the run host).

The OxiCloud sources ship a `.cargo/config.toml` with:

```toml
[target.'cfg(any(target_arch = "x86_64", target_arch = "aarch64"))']
rustflags = ["-C", "target-cpu=native"]
```

`rustPlatform.buildRustPackage` does not neutralize it, so the flag is honored.
When the package is built on a recent CPU and run on an older one, it crashes at
startup with SIGILL (illegal instruction), before any application code runs.

### Steps to reproduce

1. Build `oxicloud` on a host with a wide instruction set (e.g. Zen 5 / AVX-512,
   or any CPU newer than the target).
2. Copy the closure to / run it on a host with an older CPU lacking those
   instructions (e.g. Intel N100, no AVX-512). This is the normal case when
   substituting from cache.nixos.org or deploying with `buildOnTarget = false`.
3. Start the service: `systemctl start oxicloud` (or run `oxicloud` directly).
4. The process dies immediately with `signal=ILL` / `code=dumped`, status 4.

### Expected behaviour

The `oxicloud` binary should run on any host of its declared platform
(`x86_64-linux`), independently of the CPU it was built on, like every other
cached Nixpkgs package. It must not be pinned to the build host's
microarchitecture via `target-cpu=native`.

### Screenshots

_No response_

### Relevant log output

```console
oxicloud.service: Started OxiCloud server.
systemd-coredump[...]: Process ... (.oxicloud-wrapp) of user 972 dumped core.

    Module .../oxicloud-0.6.0/bin/.oxicloud-wrapped without build-id.
    Stack trace of thread ...:
    #0  ... _RNvNtCsjk69aaednnH_3std2rt19lang_start_internal (.oxicloud-wrapped + 0x135529f)
    #1  ... main (.oxicloud-wrapped + 0x2da58c)
    #2  ... __libc_start_call_main (libc.so.6 + 0x2b285)
    #3  ... __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
    #4  ... _start (.oxicloud-wrapped + 0x1865c5)
    ELF object binary architecture: AMD x86-64
oxicloud.service: Main process exited, code=dumped, status=4/ILL
oxicloud.service: Failed with result 'core-dump'.

Build host CPU: AMD Ryzen 9 9955HX (Zen 5, AVX-512)
Run host CPU:   Intel N100 (Gracemont, no AVX-512)
```

### Additional context

Root cause is the upstream `.cargo/config.toml` pinning `target-cpu=native`.
Suggested fix in `pkgs/by-name/ox/oxicloud/package.nix` — neutralize it so the
build targets the generic `x86-64` baseline like the rest of Nixpkgs:

```nix
postPatch = ''
  # Upstream pins `target-cpu=native`, making the binary non-portable
  # (breaks the binary cache). Build for the generic baseline instead.
  rm -f .cargo/config.toml .cargo/config
'';
```

or, equivalently:

```nix
env.RUSTFLAGS = "-C target-cpu=x86-64";
```

Note: OxiCloud's hot paths (BLAKE3 hashing, etc.) already do runtime SIMD
dispatch, so the generic baseline keeps essentially all the performance while
remaining portable. Any raised floor should be opt-in and not exceed
`x86-64-v2` for a cached package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/7ypmb5a53gpaazj8z0glcl16dx6rx88n-nixos-25.05.809261.7c815e513adb/nixos`

### Notify maintainers

@flashonfire 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528502
