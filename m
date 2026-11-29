From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deno (rusty-v8 on nixos-26.05)
Date: Sun, 29 Nov 2026 21:43:03 +0000
Message-ID: <595242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595242
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. On x86_64-linux, use Nixpkgs revision `2ced669bc364aaadc953d5891c0d3edb6f521a00` from `nixos-26.05`.
2. Build `deno.passthru.librusty_v8` from source:

   ```sh
   nix build --no-link --option substitute false 'github:NixOS/nixpkgs/2ced669bc364aaadc953d5891c0d3edb6f521a00#deno.passthru.librusty_v8'
   ```

The failure was observed as a dependency of a NixOS system build in a CI container with `sandbox = false`; the direct command above evaluates to the same failing derivation but has not yet been independently rerun.

### Can Hydra reproduce this build failure?

Not established for this revision. Hydra successfully built the same rusty-v8 version on a different Nixpkgs revision: https://hydra.nixos.org/build/353951646 (step 1).

### Link to Hydra build job

https://hydra.nixos.org/build/353951646

### Relevant log output

```console
ERROR at //build/toolchain/gcc_toolchain.gni:413:13: Assignment had no effect.
            [ get_path_info(rebase_path(ar, ".", root_out_dir), "abspath") ]
            ^--------------------------------------------------------------
You set the variable "inputs" here and it was unused before it went
out of scope.

Via these template invocations:
  clang_toolchain("clang_ppc64")  //build/toolchain/linux/BUILD.gn:11
  gcc_toolchain("clang_ppc64")  //build/toolchain/gcc_toolchain.gni:996
  single_gcc_toolchain("clang_ppc64")  //build/toolchain/gcc_toolchain.gni:961
```

### Additional context

The affected versions are `rusty-v8 150.4.0` and `deno 2.9.8`. The failed build blocks `yt-dlp`, which uses Deno as its default JavaScript runtime.

The failing stable revision uses GN `0-unstable-2026-03-05`; the successful Hydra comparison used GN `0-unstable-2026-08-14`. In a subsequent test on the NixOS host with sandboxing enabled, overriding only `gn` in the stable revision's `librusty_v8` with the newer GN passed the failing GN generation step and built rusty-v8 successfully. This suggests a GN compatibility issue; further testing is planned. The CI container and host use different sandbox settings, so this is not yet a controlled test of GN alone.

The investigation and issue draft were assisted by an LLM and reviewed by the submitter.

### System metadata

```text
system: x86_64-linux
host os: Linux 6.18.64, NixOS 26.05 (Yarara), 26.05.20261124.5b31ff9
multi-user: yes
host sandbox: yes (CI container: no)
Nix: 2.34.9
channels(root): nixos-26.05
```

### Notify maintainers

@06kellyjac @ofalvai @Mynacol

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

### Is this issue important to you?

Add a 👍 reaction to issues you find important.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595242
