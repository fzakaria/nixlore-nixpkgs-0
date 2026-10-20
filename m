From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openvino: fixed pybind11 dependency
Date: Tue, 20 Oct 2026 01:27:37 +0000
Message-ID: <576186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576186
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pybind11 update to 3.1.0 https://github.com/NixOS/nixpkgs/pull/550949 broken openvino as it's used by frigate

Concretely
```
 # BROKEN — nixpkgs with pybind11 3.1.0
 nix shell --impure --expr '
 let pkgs = (builtins.getFlake "github:NixOS/nixpkgs/f0b687e10c0c5b2f199ca57127071ef922c0f92d").legacyPackages.x86_64-linux;
 in pkgs.python313.withPackages (ps: [ ps.openvino ps.numpy ])
 ' -c python3 -c 'import openvino as ov; ov.Tensor(ov.Type.f32, (1, 3, 320, 320))'
```
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import openvino as ov; ov.Tensor(ov.Type.f32, (1, 3, 320, 320))
                           ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
RuntimeError: Could not activate conditional_keep_alive!
```
```bash
 # WORKS — nixpkgs with pybind11 3.0.4
 nix shell --impure --expr '
 let pkgs = (builtins.getFlake "github:NixOS/nixpkgs/55bfb4d7437bd4e09ab7cba58a43bd68eb310044").legacyPackages.x86_64-linux;
 in pkgs.python313.withPackages (ps: [ ps.openvino ps.numpy ])
 ' -c python3 -c 'import openvino as ov; ov.Tensor(ov.Type.f32, (1, 3, 320, 320))'
```
Downstream this breaks frigate configured to use openvino which fails to start detector
```
 Oct 18 12:42:33 frigate frigate[670]: Traceback (most recent call last):
 Oct 18 12:42:33 frigate frigate[670]:   File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/multiprocessing/process.py", line 313, in _bootstrap
 Oct 18 12:42:33 frigate frigate[670]:     self.run()
 Oct 18 12:42:33 frigate frigate[670]:     ~~~~~~~~^^
 Oct 18 12:42:33 frigate frigate[670]:   File "/nix/store/1wg2b9hk6a1f946zycz7fdr0n30p8vb3-frigate-0.18.2/lib/python3.13/site-packages/frigate/object_detection/base.py", line 171, in run
 Oct 18 12:42:33 frigate frigate[670]:     detections = object_detector.detect_raw(input_frame)
 Oct 18 12:42:33 frigate frigate[670]:   File "/nix/store/1wg2b9hk6a1f946zycz7fdr0n30p8vb3-frigate-0.18.2/lib/python3.13/site-packages/frigate/object_detection/base.py", line 101, in
 detect_raw
 Oct 18 12:42:33 frigate frigate[670]:     return self.detect_api.detect_raw(tensor_input=tensor_input)  # type: ignore[no-any-return]
 Oct 18 12:42:33 frigate frigate[670]:            ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
 Oct 18 12:42:33 frigate frigate[670]:   File "/nix/store/1wg2b9hk6a1f946zycz7fdr0n30p8vb3-frigate-0.18.2/lib/python3.13/site-packages/frigate/detectors/plugins/openvino.py", line 172, in
 detect_raw
 Oct 18 12:42:33 frigate frigate[670]:     outputs = self.runner.run({input_name: tensor_input})
 Oct 18 12:42:33 frigate frigate[670]:   File "/nix/store/1wg2b9hk6a1f946zycz7fdr0n30p8vb3-frigate-0.18.2/lib/python3.13/site-packages/frigate/detectors/detection_runners.py", line 452,
 in run
 Oct 18 12:42:33 frigate frigate[670]:     input_tensor = ov.Tensor(input_element_type, input_data.shape)
 Oct 18 12:42:33 frigate frigate[670]: RuntimeError: Could not activate conditional_keep_alive!
 Oct 18 12:42:34 frigate frigate[466]: [2026-10-18 12:42:34] frigate.watchdog               INFO    : Detection appears to have stopped. Exiting Frigate...
```
## Things done

openvino comes packaged with submodule for pybind11.  cmake does not define maximum version and arguably it should as it's broken with 3.1.0 however by changing this package to simply use submodule pulled with fetchSubmodules = true; this fixes the issue.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576186
base-commit: fdf33128068d255ecb00b530be434c46df85316c
