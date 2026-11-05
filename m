From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel-graphics-compiler: use-after-free in SPIR-V translator crashes OpenCL kernel compilation
Date: Thu, 05 Nov 2026 22:38:50 +0000
Message-ID: <583806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583806
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`intel-graphics-compiler` and the copy bundled with `intel-compute-runtime-legacy1` use SPIRV-LLVM-Translator versions with a use-after-free in `OCLToSPIRVBase::runOCLToSPIRV`. It can crash OpenCL kernel compilation, most often when kernels are compiled in parallel.

The function erases instructions in `ValuesToDelete`, then calls `dyn_cast<GlobalValue>` on the same freed pointers. That call reads the type byte of each freed instruction.

The impact depends on what that byte holds at the time. If it still has its original value, the check fails, nothing else happens and the compile succeeds. If the memory has been overwritten with a value that marks a global value, LLVM tries to unlink the freed memory from a list and crashes or corrupts the heap. Other threads can reuse freed memory between the two steps. In a replay of 20 kernels captured from OpenVINO, stock IGC failed 0 of 100 runs on one thread and 15 of 100 on 12 threads, with runs alternating.

The read did not change compiler output in testing. With stock IGC, 21 kernels gave `.spv` and `.bin` output identical to a patched build at no fill and at fill bytes 4, 7, 50, 100, 165, 200 and 255. At fill bytes 1, 2 and 3, stock compiled only 1, 3 and 5 of the 21 kernels, and those also matched. Security impact was not assessed.

Upstream fixed this in KhronosGroup/SPIRV-LLVM-Translator@aea1ac74e (KhronosGroup/SPIRV-LLVM-Translator#2109) in 2023. The fix is on `main`, on `llvm_release_140` and on `llvm_release_180` and later. It is not on `llvm_release_160` or `llvm_release_170`. Nixpkgs pins v16.0.24 for the legacy package and v17.0.26 for the main package. A fix for the legacy package is proposed in #583861, and backports to the unfixed branches are requested in https://github.com/KhronosGroup/SPIRV-LLVM-Translator/issues/4151.

### Steps to reproduce

No GPU is needed. Tested on x86_64-linux at nixpkgs 1d060086d60c.

1. Save the script below as `repro.sh`.
2. Run `chmod +x repro.sh && ./repro.sh`.

The compile aborts when freed memory is filled with byte 1, the LLVM value ID for `GlobalAlias`. It passes with no fill and with byte 165. Valgrind reports the invalid read without any fill.

repro.sh
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p intel-compute-runtime valgrind
#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/1d060086d60cb76a40cf37109f979d88a5bd6396.tar.gz

# Reproduces the OCLToSPIRV use-after-free. No GPU is needed.
cd "$(mktemp -d)" || exit 1
ulimit -c 0

{
  echo 'kernel void k(global float *a) {'
  for i in $(seq 0 39); do echo "  a[$i] = convert_float(a[$i]);"; done
  echo '}'
} > t.cl

build() { ocloc compile -file t.cl -device tgllp > /dev/null 2>&1; }

build
echo "no fill: exit $?"
MALLOC_PERTURB_=1 build
echo "fill byte 1: exit $?"
MALLOC_PERTURB_=165 build
echo "fill byte 165: exit $?"
valgrind --undef-value-errors=no ocloc compile -file t.cl -device tgllp 2>&1 |
  grep -A1 -m1 'Invalid read'
```
The legacy package behaves the same with `ocloc-24.35.1 compile -file t.cl -device cfl`. It also needs `LD_LIBRARY_PATH` set to the lib directory of its bundled IGC, because `ocloc-24.35.1` does not find `libigdfcl.so.2` otherwise. A fix for that is suggested in https://github.com/NixOS/nixpkgs/pull/576944#issuecomment-6677020957.

### Expected behaviour

Kernels compile without reading freed memory.

### Relevant log output

Valgrind output from a debug-info build of the legacy IGC 2.34.4, abbreviated:
```console
Invalid read of size 1
   at SPIRV::OCLToSPIRVBase::runOCLToSPIRV(llvm::Module&) (OCLToSPIRV.cpp:184)
Address 0x4b94ff0 is 80 bytes inside a block of size 144 free'd
   at operator delete(void*)
   by llvm::Instruction::eraseFromParent() (Instruction.cpp:83)
   by SPIRV::OCLToSPIRVBase::runOCLToSPIRV(llvm::Module&) (OCLToSPIRV.cpp:182)
```
### Workaround

Set `OV_COMPILATION_NUM_THREADS=1` in the environment of the process that runs OpenVINO. OpenVINO then compiles one kernel at a time. This avoided the crash in the tests below, but the invalid read remains. The reproducer still aborts on one thread when freed memory is filled, so this is a mitigation and not a fix.

For Frigate on NixOS:
```nix
systemd.services.frigate.environment.OV_COMPILATION_NUM_THREADS = "1";
```
This was tested on an i7-8700 with Frigate 0.18.2's OpenVINO, the legacy package and a cold cache. Compile time rose from about 3 seconds to about 12 seconds.

| Test | With the variable | Without it |
| --- | --- | --- |
| Direct `compile_model` call | 0 of 30 crashed | 19 of 30 crashed |
| Inside Frigate's `FrigateProcess` class | 0 of 15 crashed | 4 of 15 crashed, 1 gave no result |

OpenVINO reported `COMPILATION_NUM_THREADS` as 1 with the variable and 12 without it. With the variable set in the Frigate service's environment and the stock legacy package, five cold starts of the service had no faults, and each compiled all 20 kernels.

### Additional context

This was found through crashes in Frigate's OpenVINO detector on an i7-8700 (UHD 630) using the legacy package. The crash happens during a cold kernel compile, so it can appear after an update. Frigate logged the following, abbreviated:
```console
Fatal Python error: Segmentation fault
  File "openvino/_ov_api.py", line 646 in compile_model
  File "frigate/detectors/detection_runners.py", line 342 in __init__
  File "frigate/detectors/plugins/openvino.py", line 61 in __init__
  File "frigate/detectors/__init__.py", line 18 in create_detector
frigate.watchdog INFO : Detection appears to have stopped. Exiting Frigate...
```
The fix was tested on the legacy IGC 2.34.4 with debug info added, replaying 20 kernels captured from OpenVINO on 12 threads with a cold cache. Without the fix, 47 of 200 runs failed. With the fix, 0 of 200 failed. Only the source changes from aea1ac74e differed between the two builds. The tree from #583861 was also run in an unmodified Frigate 0.18.2 service with the thread setting removed. Ten cold starts had no faults, and each compiled all 20 kernels.

The same commit also applies to the v17.0.26 source. In the reproducer with fill bytes 1, 2 and 3, the stock 2.40.13 failed 9 of 9 runs and a patched 2.40.13 failed 0 of 9. Valgrind reported 40 errors on stock and none with the patch.

Frigate's Docker install script uses IGC v2.32.7 with compute-runtime 26.14 for its standard stack. That pair aborted in 9 of 9 runs of the reproducer's compile with fill bytes 1, 2 and 3, using `ocloc-26.14.1`, and passed with no fill and with byte 165. The script's legacy stack uses IGC 1.0.17537.24, which uses translator `llvm_release_140`, the branch that has the fix. The IGC libraries in both stacks are byte-identical to those in the `frigate:0.18.2` image. With the image's legacy libraries, replay failed 0 of 100 runs and Valgrind reported no errors.

Valgrind also reports an unrelated 8-byte read past an arena block in vISA `G4_INST::isOptBarrier`, with and without the fix. It is harmless. In the debug-info build where it appears, GCC passes `reg.phyReg` by value into `G4_VarBase::isAreg`, so the caller loads it before the callee checks the variable kind. For a physical register at the end of a block, that load runs past the block, and the callee ignores the value.

Disclosure: This report was drafted with Claude Code (Claude Opus 5.5), which also ran the debugging and tests. I reviewed the report before submitting it.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261103.1d06008`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.9`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/p7yx739q7ips4f9a1a26k509id1kd85i-source`

### Notify maintainers

@fleaz @SuperSandro2000 @recutita

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583806
