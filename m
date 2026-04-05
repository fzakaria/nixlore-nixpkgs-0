From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Sun, 05 Apr 2026 01:06:59 +0000
Message-ID: <506820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary of Changes

This is a new attempt at https://github.com/NixOS/nixpkgs/pull/501337.

rocprofv3 is a profiler for AMD which supersedes rocprof and rocprofv2. This package is provided by rocprofiler-sdk. Several fixes to rocprofiler-sdk were required to make this buildable and to devendor as many dependencies as I could, I pushed them [here](https://github.com/ROCm/rocm-systems/commits/users/Snektron/rocprofiler-sdk-build-fixes/) and applied them using `patches`.

I couldn't really devendor all dependencies: Some are forks with random changes applied, some are a bit more complex (perfetto). Not really sure what to do about those, but at least the relatively low-hanging fruits have all been done.

I've also bumped a related dependency (elfio). I didn't see any other packages that use this, so I don't think there should be too much trouble with that.

In order for rocprofv3 to properly work, rocprofiler-register support is needed in CLR and rocm-runtime. Previously, this was disabled, due to a circular dependency. It seems like CLR is no longer needed to build rocprofiler-register though, so I've cleaned up the package (including devendoring its glog and fmt dependencies).

Changing CLR and rocm-runtime causes many ROCm packages to rebuilt. I doubt that it would cause any problems, I don't have the computational capacity to rebuild everything...

Please let me know if I should split these changes up into multiple pull requests.

## Testing

In order to test that rocprofiler-sdk works, you can use something like this:
```cpp
#include <hip/hip_runtime.h>

__global__ void test() {}

int main() {
    test<<<1, 1>>>();
    hipDeviceSynchronize();
}
```
```
$ clang++ -otest-nix ./test.hip
$ rocprofv3 --log-level trace --hip-trace --hsa-trace --kernel-trace -d out --output-format csv -- ./test-nix
```
This should produce `out/x_kernel_trace.csv`, `out/x_hsa_api_trace.csv`, `out/x_hip_api_trace.csv`, and `out/x_agent_info.csv` with some data.

## Things done

- Built on platform:
  - [x] x86_64-linux
    - I've tested rocprofiler-sdk as well as some test ROCm programs.
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506820
base-commit: 81198865596f60d466dea59f50c6eeeeb95fc299
