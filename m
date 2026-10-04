From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Sun, 04 Oct 2026 17:55:03 +0000
Message-ID: <570230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the source-built [OpenVINO Intel NPU Compiler](https://github.com/openvinotoolkit/npu_compiler) so OpenVINO can run models on Intel NPUs, and makes `intel-npu-driver` load it from the compiler's store path. This replaces the prebuilt tarball in #553041; thanks to @0xMRTT for the groundwork.

- Built with upstream's `cid-linux` preset against the OpenVINO revision pinned in `validation/openvino_config.json`; the `openvino` package's source does not build with it.
- `update.sh` uses nix-update for `version` and `src`, and `update-source-version` for `openvinoSrc`.
- `openvino`: keeps Level Zero in the RUNPATH and applies the driver runpath.

## Testing

The current revision was rebuilt on Arrow Lake-S (Core Ultra 200); a `MatMul`+`ReLU` model compiled and run on the NPU through the store-path driver matches NumPy.

Patched `intel-npu-driver` 1.38.0 with OpenVINO 2026.4.0 on Arrow Lake-S: a static `Add` model runs on the NPU with the expected output, without library-path overrides or a system rebuild. `strace` shows the loader opening from the compiler's store path; the stock driver fails with `ENOENT` in its own store directory.

Full recognition with OpenVINO GenAI runs on the NPU with the store-path build and transcribes `jfk.wav` correctly. Whisper-tiny fp16, 11 s audio, 20 runs:

| Device | Median | p90 | Process CPU | Throughput |
|---|---|---|---|---|
| CPU | 91 ms | 92 ms | 6.62 cores | 11.0/s |
| NPU | 112 ms | 112 ms | 0.41 cores | 9.0/s |

The NPU is 23% slower on this model but uses 1/16 of the CPU. The accuracy and timing numbers below are from an earlier build that placed the compiler beside the driver:

- `MatMul`+`Add`: NPU matches CPU within `3.0e-4`, ~1.2 ms NPU busy per inference.
- Whisper-tiny encoder (static 30 s): NPU and GPU match CPU, ~63 ms NPU busy per pass.
- Unbounded dynamic shapes (e.g. the streaming Zipformer in fcitx5-vinput) still fail until bounded.

Repro: Whisper-tiny encoder on NPU and GPU
Run from a nixpkgs checkout containing this PR, on a host with NPU access. Select the newly built userspace driver so no system activation is needed:
```console
$ base=https://huggingface.co/OpenVINO/whisper-tiny-fp16-ov/resolve/main
$ curl -L -O $base/openvino_encoder_model.xml -O $base/openvino_encoder_model.bin
$ driver=$(nix-build --no-out-link -A intel-npu-driver)
$ env -u LD_LIBRARY_PATH -u NPU_ALT_DEPENDENCY_PATH ZE_ENABLE_ALT_DRIVERS="$driver/lib/libze_intel_npu.so" nix shell --impure --expr '(import ./. {}).python3.withPackages (ps: [ ps.numpy ps.openvino ])' -c python3 - <<'PY'
import numpy as np
import openvino as ov

core = ov.Core()
model = core.read_model("openvino_encoder_model.xml")
model.reshape([1, 80, 3000])  # only the batch dimension is dynamic
x = np.zeros((1, 80, 3000), np.float32)
for dev in ("CPU", "GPU", "NPU"):
    y = np.asarray(list(core.compile_model(model, dev)(x).values())[0])
    print(dev, "OK", y.shape)
PY
```
Whisper's encoder is static, so the NPU compiler accepts it. The streaming Zipformer in the fcitx5-vinput registry is unbounded and still needs fixed shapes.

Repro: full recognition with OpenVINO GenAI
The end-to-end check is `openvino_genai`:
```python
import wave
import numpy as np
import openvino_genai as og

with wave.open("jfk.wav") as w:
    speech = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float32) / 32768.0

print(og.WhisperPipeline("<whisper model dir>", "NPU").generate(speech).texts[0])
```
`generate` takes decoded samples, not a file path. Use the same `ZE_ENABLE_ALT_DRIVERS` as above: it needs the full `.so` path, a directory is silently ignored and the NPU then drops out of `available_devices`.

Verifying the updater
With `version` set back to `2026.28-rc2` and both hashes and the `openvinoSrc` rev replaced by dummies, `./update.sh` restores `package.nix` byte for byte. A second run exits immediately as up to date.

AI assistance (code, commit messages and this description): DeepSeek Harness (deepseek-v4.1-flash), OpenCode (GPT-6.1 Sol), Claude Code (Claude Opus 5.5).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570230
base-commit: eca943107b8ccdafb3ca41db9f8bdafcdc45f4a4
