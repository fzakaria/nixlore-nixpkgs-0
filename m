From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: hdmi_cec component does not work
Date: Sat, 15 Aug 2026 02:40:39 +0000
Message-ID: <552855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552855
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

home assistant has `HDMI-CEC` integration built in. It uses `pyCEC` which uses `libcec` python bindings under the hood. The `libcec` package in `nixpkgs` does not build python bindings which breaks `pyCEC`. My temporary fix is to override both packages, in `libcec` I add `python` and `swig` to generate python bindings (https://github.com/Pulse-Eight/libcec/blob/3519af0715e654c43382423d843ad658f2e01cb4/src/libcec/cmake/CheckPlatformSupport.cmake#L297-L298). In `pyCEC` I copy over generated bindings and shared object from `libcec`. This fixes this issue but it's not ideal. I don't have idea how to fix that properly, maybe we should split `libcec` into 2 packages, one with base `libcec` package and another one with only python bindings. This is how my overlay looks 
```nix
nixpkgs.overlays = [
  (final: prev: {
    libcec = prev.libcec.overrideAttrs (drv: {
      nativeBuildInputs = drv.nativeBuildInputs ++ [ prev.swig ];
      buildInputs = drv.buildInputs ++ [ prev.home-assistant.python3Packages.python ];
    });
    pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
      (python-final: python-prev: {
        pycec = python-prev.pycec.overrideAttrs (drv: {
          postInstall = ''
            cp ${final.libcec}/lib/*/site-packages/cec.py $out/${prev.home-assistant.python3Packages.python.sitePackages}
            cp ${final.libcec}/lib/*/site-packages/_pycec.so $out/${prev.home-assistant.python3Packages.python.sitePackages}
          '';
        });
      })
    ];
  })
];

### Steps to reproduce

1. [set up minimal home-assistant module](https://wiki.nixos.org/wiki/Home_Assistant#Declarative_configuration), add `hdmi_cec` to extra components, add fix for cec access
```nix
services.home-assistant = {
  ...
  extraComponents = [ ... "hdmi_cec" ];
};
```
2. log in to home assistant panel, set up home, add `HDMI-CEC` integration
3. observe error in home assistant logs:
```js
ERROR (MainThread) [homeassistant.setup] Error during setup of component hdmi_cec: No module named 'cec'
Traceback (most recent call last):
  File "/nix/store/v7l37vml973xdg0xvc8lmynkx7v84ghf-homeassistant-2026.8.1/lib/python3.14/site-packages/homeassistant/setup.py", line 425, in _async_setup_component
    result = await task
             ^^^^^^^^^^
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/concurrent/futures/thread.py", line 86, in run
    result = ctx.run(self.task)
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/concurrent/futures/thread.py", line 73, in run
    return fn(*args, **kwargs)
  File "/nix/store/v7l37vml973xdg0xvc8lmynkx7v84ghf-homeassistant-2026.8.1/lib/python3.14/site-packages/homeassistant/components/hdmi_cec/__init__.py", line 221, in setup
    adapter = CecAdapter(
        name=display_name[:12], activate_source=False, device_type=device_type
    )
  File "/nix/store/2rggqas58lgc1gda0nk6v7g50xdkygqp-python3.14-pycec-0.6.0/lib/python3.14/site-packages/pycec/cec.py", line 20, in __init__
    import cec
ModuleNotFoundError: No module named 'cec'
```

### Expected behaviour

`HDMI-CEC` integration working without errors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.11 (Zokor), 26.11.20260810.2fcb964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/v3q54nkmkyvlrqihq7gjqpmsgan83049-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552855
