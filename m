From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu: v11.0.0 breaks linux-builder under darwin
Date: Fri, 05 Jun 2026 09:00:23 +0000
Message-ID: <528299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528299
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I have ran into this when leveraging the linux-builder on a nix-darwin config pointing to `nixpkgs-unstable` (where #502485 is already applied so `qemu` is at v11.0.0). Once the configuration is activated, you'll see the VM service is on a crash loop, quitting with exit code `134`.

This seems to fail on an HVF-related assertion `hvf_arch_init_vcpu`.

### Steps to reproduce

You can see it with `sudo launchctl print system/org.nixos.linux-builder`.

Also can inspect crash reports at `/Library/Logs/DiagnosticReports/qemu-system-aarch64*.ips`. You'll see:

```text
Exception: {
  "codes": "0x0000000000000000, 0x0000000000000000",
  "rawCodes": [
    0,
    0
  ],
  "type": "EXC_CRASH",
  "signal": "SIGABRT"
}
Termination: {
  "flags": 0,
  "code": 6,
  "namespace": "SIGNAL",
  "indicator": "Abort trap: 6",
  "byProc": "qemu-system-aarch64",
  "byPid": 37618
}
Faulting thread: 5 (*/HVF)
  0: __pthread_kill (offset 38320)
  1: pthread_kill (offset 26760)
  2: abort (offset 497744)
  3: g_assertion_message (offset 487600)
  4: g_assertion_message_expr (offset 487716)
  5: hvf_arch_init_vcpu (offset [5539848](tel:5539848))
  6: hvf_cpu_thread_fn (offset 660808)
  7: qemu_thread_start (offset [10344048](tel:10344048))
  8: _pthread_start (offset 27656)
  9: thread_start (offset 7080)
```

### Expected behaviour

This should work without issues on macOS systems on the latest version of `qemu`. Currently pinning `linux-builder`'s package to the latest stable (including 26.05 which uses `qemu` v10.2.2) fixes this.

### Screenshots

_No response_

### Relevant log output

```console
Exception: {
  "codes": "0x0000000000000000, 0x0000000000000000",
  "rawCodes": [
    0,
    0
  ],
  "type": "EXC_CRASH",
  "signal": "SIGABRT"
}
Termination: {
  "flags": 0,
  "code": 6,
  "namespace": "SIGNAL",
  "indicator": "Abort trap: 6",
  "byProc": "qemu-system-aarch64",
  "byPid": 37618
}
Faulting thread: 5 (*/HVF)
  0: __pthread_kill (offset 38320)
  1: pthread_kill (offset 26760)
  2: abort (offset 497744)
  3: g_assertion_message (offset 487600)
  4: g_assertion_message_expr (offset 487716)
  5: hvf_arch_init_vcpu (offset [5539848](tel:5539848))
  6: hvf_cpu_thread_fn (offset 660808)
  7: qemu_thread_start (offset [10344048](tel:10344048))
  8: _pthread_start (offset 27656)
  9: thread_start (offset 7080)
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/slrb6y4glmnzavmh5bfzh0fnxbvbm6wk-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/528299
