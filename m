From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/frigate: fails to start detectors that use JIT compiled models
Date: Fri, 09 Oct 2026 21:31:12 +0000
Message-ID: <572255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572255
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The hardening to frigate introduced as part of https://github.com/NixOS/nixpkgs/pull/541441 set `MemoryDenyWriteExecute = true`

Overriding this value to false via `systemd.services.frigate.serviceConfig.MemoryDenyWriteExecute = mkForce false;` allows frigate to start again.  

### Steps to reproduce

In my case configured with detectors, frigate fails to start with detectors
```nix
detectors.ov_0 = {
    type = "openvino";
    device = "GPU";
};
```

### Expected behaviour

Start hardware accelerated detectors.

### Screenshots

_No response_

### Relevant log output

```console
Oct 09 16:59:02 frigate frigate[26255]: Process frigate.detector:ov_0:
Oct 09 16:59:02 frigate frigate[26255]: Traceback (most recent call last):
Oct 09 16:59:02 frigate frigate[26255]:   File "/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/multiprocessing/process.py", line 313, in _bootstrap
Oct 09 16:59:02 frigate frigate[26255]:     self.run()
Oct 09 16:59:02 frigate frigate[26255]:     ~~~~~~~~^^
Oct 09 16:59:02 frigate frigate[26255]:   File "/nix/store/swwmlmi2kg68wxx7bl1ghysxihs1fpay-frigate-0.18.0/lib/python3.13/site-packages/frigate/object_detection/base.py", line 143, in run
Oct 09 16:59:02 frigate frigate[26255]:     object_detector = LocalObjectDetector(detector_config=self.detector_config)
Oct 09 16:59:02 frigate frigate[26255]:   File "/nix/store/swwmlmi2kg68wxx7bl1ghysxihs1fpay-frigate-0.18.0/lib/python3.13/site-packages/frigate/object_detection/base.py", line 62, in __init__
Oct 09 16:59:02 frigate frigate[26255]:     self.detect_api = create_detector(detector_config)
Oct 09 16:59:02 frigate frigate[26255]:                       ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
Oct 09 16:59:02 frigate frigate[26255]:   File "/nix/store/swwmlmi2kg68wxx7bl1ghysxihs1fpay-frigate-0.18.0/lib/python3.13/site-packages/frigate/detectors/__init__.py", line 18, in create_detector
Oct 09 16:59:02 frigate frigate[26255]:     return api(detector_config)
Oct 09 16:59:02 frigate frigate[26255]:   File "/nix/store/swwmlmi2kg68wxx7bl1ghysxihs1fpay-frigate-0.18.0/lib/python3.13/site-packages/frigate/detectors/plugins/openvino.py", line 61, in __init__
Oct 09 16:59:02 frigate frigate[26255]:     self.runner = OpenVINOModelRunner(
Oct 09 16:59:02 frigate frigate[26255]:                   ~~~~~~~~~~~~~~~~~~~^
Oct 09 16:59:02 frigate frigate[26255]:         model_path=detector_config.model.path,
Oct 09 16:59:02 frigate frigate[26255]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 09 16:59:02 frigate frigate[26255]:         device=detector_config.device,
Oct 09 16:59:02 frigate frigate[26255]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 09 16:59:02 frigate frigate[26255]:         model_type=detector_config.model.model_type,
Oct 09 16:59:02 frigate frigate[26255]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 09 16:59:02 frigate frigate[26255]:     )
Oct 09 16:59:02 frigate frigate[26255]:     ^
Oct 09 16:59:02 frigate frigate[26255]:   File "/nix/store/swwmlmi2kg68wxx7bl1ghysxihs1fpay-frigate-0.18.0/lib/python3.13/site-packages/frigate/detectors/detection_runners.py", line 342, in __init__
Oct 09 16:59:02 frigate frigate[26255]:     self.compiled_model = self.ov_core.compile_model(
Oct 09 16:59:02 frigate frigate[26255]:                           ~~~~~~~~~~~~~~~~~~~~~~~~~~^
Oct 09 16:59:02 frigate frigate[26255]:         model=model_path, device_name=device
Oct 09 16:59:02 frigate frigate[26255]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 09 16:59:02 frigate frigate[26255]:     )
Oct 09 16:59:02 frigate frigate[26255]:     ^
Oct 09 16:59:02 frigate frigate[26255]:   File "/nix/store/a8kgdp47lzw1g34cm3vz8551917w76zy-python3.13-openvino-2026.4.0/lib/python3.13/site-packages/openvino/_ov_api.py", line 646, in compile_model
Oct 09 16:59:02 frigate frigate[26255]:     super().compile_model(model, device_name, {} if config is None else config),
Oct 09 16:59:02 frigate frigate[26255]:     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Oct 09 16:59:02 frigate frigate[26255]: RuntimeError: Exception from src/inference/src/cpp/core.cpp:132:
Oct 09 16:59:02 frigate frigate[26255]: Exception from src/inference/src/dev/plugin.cpp:59:
Oct 09 16:59:02 frigate frigate[26255]: can't protect
Oct 09 16:59:20 frigate frigate[26044]: Exception in thread frigate_watchdog:
Oct 09 16:59:20 frigate frigate[26044]: [2026-10-09 16:59:20] frigate.watchdog               INFO    : Detection appears to have stopped. Exiting Frigate...
Oct 09 16:59:20 frigate frigate[26044]: Traceback (most recent call last):
Oct 09 16:59:20 frigate frigate[26044]:   File "/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/threading.py", line 1044, in _bootstrap_inner
Oct 09 16:59:20 frigate frigate[26044]:     self.run()
Oct 09 16:59:20 frigate frigate[26044]:     ~~~~~~~~^^
Oct 09 16:59:20 frigate frigate[26044]:   File "/nix/store/swwmlmi2kg68wxx7bl1ghysxihs1fpay-frigate-0.18.0/lib/python3.13/site-packages/frigate/watchdog.py", line 134, in run
Oct 09 16:59:20 frigate frigate[26044]:     restart_frigate()
Oct 09 16:59:20 frigate frigate[26044]:     ~~~~~~~~~~~~~~~^^
Oct 09 16:59:20 frigate frigate[26044]:   File "/nix/store/swwmlmi2kg68wxx7bl1ghysxihs1fpay-frigate-0.18.0/lib/python3.13/site-packages/frigate/util/services.py", line 35, in restart_frigate
Oct 09 16:59:20 frigate frigate[26044]:     proc = psutil.Process(1)
Oct 09 16:59:20 frigate frigate[26044]:   File "/nix/store/bljjllpz05bnn2zr68jh21p0kr7ggafh-python3.13-psutil-7.2.2/lib/python3.13/site-packages/psutil/__init__.py", line 313, in __init__
Oct 09 16:59:20 frigate frigate[26044]:     self._init(pid)
Oct 09 16:59:20 frigate frigate[26044]:     ~~~~~~~~~~^^^^^
Oct 09 16:59:20 frigate frigate[26044]:   File "/nix/store/bljjllpz05bnn2zr68jh21p0kr7ggafh-python3.13-psutil-7.2.2/lib/python3.13/site-packages/psutil/__init__.py", line 359, in _init
Oct 09 16:59:20 frigate frigate[26044]:     raise NoSuchProcess(pid, msg=msg) from None
Oct 09 16:59:20 frigate frigate[26044]: psutil.NoSuchProcess: process PID not found (pid=1)
```

### Additional context

_No response_

### System metadata

I should mention this is running in a container, so the output is from from host running the nixos container.
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261008.e7439b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/2010s04mqpq7q1kch0ddc9b429s2vh9v-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572255
