From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/frigate: drop the write^execute restriction
Date: Sat, 17 Oct 2026 11:50:22 +0000
Message-ID: <575222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575222
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using OpenVINO as the model executor, this limitation prevents the model from being loaded at all with an exception as follows:
```
Process frigate.detector:ov:
Traceback (most recent call last):
  File "/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/multiprocessing/process.py", line 313, in _bootstrap
    self.run()
    ~~~~~~~~^^
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/object_detection/base.py", line 143, in run
    object_detector = LocalObjectDetector(detector_config=self.detector_config)
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/object_detection/base.py", line 62, in __init__
    self.detect_api = create_detector(detector_config)
                      ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/detectors/__init__.py", line 18, in create_detector
    return api(detector_config)
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/detectors/plugins/openvino.py", line 61, in __init__
    self.runner = OpenVINOModelRunner(
                  ~~~~~~~~~~~~~~~~~~~^
        model_path=detector_config.model.path,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        device=detector_config.device,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        model_type=detector_config.model.model_type,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/z17l2l4r35vvi9012inb4acp96641wf7-frigate-0.18.1/lib/python3.13/site-packages/frigate/detectors/detection_runners.py", line 342, in __init__
    self.compiled_model = self.ov_core.compile_model(
                          ~~~~~~~~~~~~~~~~~~~~~~~~~~^
        model=model_path, device_name=device
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/a8kgdp47lzw1g34cm3vz8551917w76zy-python3.13-openvino-2026.4.0/lib/python3.13/site-packages/openvino/_ov_api.py", line 646, in compile_model
    super().compile_model(model, device_name, {} if config is None else config),
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
RuntimeError: Exception from src/inference/src/cpp/core.cpp:132:
Exception from src/inference/src/dev/plugin.cpp:59:
can't protect
```
Frigate continues running (because its supervisor process upon noticing a detector crash fails to kill the frigate process,) but detections will not work.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Tested my local setup with this change applied.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575222
base-commit: 557f48e5754a84062df4437ad7988cfe6c0dc4f3
