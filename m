From: "GEMISIS" <GEMISIS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: build failures
Date: Fri, 14 Nov 2025 15:09:10 +0000
Message-ID: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605
X-GitHub-Login: GEMISIS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Trying to get the latest version of open-webui and am hitting a bunch of build failures. There's an issue with several langchain tests requiring a bash shell, conflicting python version requirements, and other various issues when it gets built, and since there's no cached version with Hydra since it's unfree, this means you have to build from source each time. Working around these with overlays but it's janky.

### Steps to reproduce

# Steps to Reproduce

The following steps reproduce the build failures encountered when
attempting to build `open-webui` on NixOS (both with and without
overlays).

These steps assume:
- NixOS 24.11 or unstable (any recent revision)
- flakes enabled
- Python 3.13 is the default interpreter in nixpkgs
- `open-webui` version 0.6.36 (current in nixpkgs)

---

## 1. Create a minimal flake using NixOS + home-manager + open-webui

**flake.nix:**

```nix
{
  description = "Minimal reproduction of open-webui build failures";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... }:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.repro-host = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          home-manager.nixosModules.home-manager

          {
            services.open-webui.enable = true;

            # Optional: allow unfree so open-webui enables MongoDB
            nixpkgs.config.allowUnfree = true;

            # Minimal config for trusted-users (builds can run as non-root)
            nix.settings.trusted-users = [ "root" ];

            # Standard options
            networking.hostName = "repro-host";
            system.stateVersion = "24.11";
          }
        ];
      };
    };
}
````

---

## 2. Attempt to build the system

Run:

```bash
sudo nixos-rebuild switch --flake .#repro-host
```

---

## 3. Observe failures in Python dependencies

During the build, the following Python packages consistently fail:

### `langchain`

* Fails due to tests invoking `/bin/bash` inside sandbox

### `langchain-community`

* Fails during test collection (21+ errors)

### `fpdf2`

* Fails due to deterministic image hash comparisons differing from upstream

---

## 4. Observe that `open-webui` fails even with dependent test suites disabled

Even when adding overlays that disable test phases for all three Python
dependencies, `open-webui` still fails during `pythonCatchConflictsPhase`
with:

* duplicate `langchain` derivations in closure
* conflict hooks aborting the build

---

## 5. If running the build as a non-root user, observe trust issues

Running:

```bash
nix build nixpkgs#open-webui
```

may emit:

```
[INFO] You are not trusted by store uri: daemon
```

which disables substituters and forces all builds to occur locally.

---

## 6. If `allowUnfree = true`, observe MongoDB builds locally

Because `mongodb` is marked unfree in nixpkgs, Hydra does not provide a
binary substitute. This causes the build to attempt:

```
/nix/store/...-mongodb-x.y.z.drv
```

which significantly increases build time and contributes to multiple
cascading failures.

---

# Result

Following the above steps reproducibly leads to:

1. Test failures in:

   * `langchain`
   * `langchain-community`
   * `fpdf2`

2. Failure of `open-webui` to pass `pythonCatchConflictsPhase` due to
   closure duplication of the `langchain` package.

3. Local rebuilds of MongoDB due to `unfree` license and no Hydra cache.

These steps should reproduce the failures consistently when building
`open-webui` from nixpkgs on NixOS.


### Expected behaviour

Should just build with no issues.

### Screenshots

_No response_

### Relevant log output

```console
# Relevant Log Output

Below is a collection of the relevant build failures encountered while
attempting to build `open-webui` on NixOS, including Python dependency
failures, test failures, and closure conflicts. All identifying system
information has been removed.

---

## 1. `langchain` test failure (`/bin/bash` missing)



error: Cannot build '...-python3.13-langchain-1.0.2.drv'.
Reason: builder failed with exit code 1.

Last 25 log lines:
FileNotFoundError: [Errno 2] No such file or directory: '/bin/bash'

--------------------------- snapshot report summary ----------------------------
22 snapshots passed.
============================= slowest 5 durations ==============================
...
=========================== short test summary info ============================



---

## 2. `langchain-community` multiple test failures



error: Cannot build '...-python3.13-langchain-community-0.3.27.drv'.
Reason: builder failed with exit code 2.

Last 25 log lines:
ERROR tests/unit_tests/agents/test_openai_assistant.py
ERROR tests/unit_tests/agents/test_react.py
ERROR tests/unit_tests/agents/test_tools.py
ERROR tests/unit_tests/callbacks/test_callback_manager.py
ERROR tests/unit_tests/chains/test_api.py
...
!!!!!!!!!!!!!!!!!!! Interrupted: 21 errors during collection !!!!!!!!!!!!!!!!!!!
================ 1 deselected, 19 warnings, 21 errors ==========================



---

## 3. `fpdf2` deterministic output test failures (hash mismatches)



error: Cannot build '...-python3.13-fpdf2-2.8.4.drv'.
Reason: builder failed with exit code 1.

Last 25 log lines:
FAILED test/image/image_types/test_insert_images.py::test_insert_png_monochromatic
FAILED test/image/image_types/test_insert_images.py::test_insert_g4_tiff
FAILED test/image/test_image_info.py::test_get_img_info
FAILED test/table/test_table_with_image.py::test_table_with_qrcode
FAILED test/template/test_flextemplate.py::test_flextemplate_rotation
FAILED test/template/test_flextemplate.py::test_flextemplate_elements
FAILED test/template/test_template.py::test_template_qrcode

= 7 failed, 1371 passed, 6 deselected, 1 xfailed, 7 warnings =



---

## 4. `open-webui` closure conflict: duplicate `langchain`

Even after disabling failing tests, `open-webui` fails during
`pythonCatchConflictsPhase` due to duplicated dependency closures.



error: Cannot build '...-open-webui-0.6.36.drv'.
Reason: builder failed with exit code 1.

Last 25 log lines:
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'langchain':

langchain 1.0.2 (/nix/store/na996kg1sd1yp076dawks7kivwl5ddma-python3.13-langchain-1.0.2)
dependency chain:
...depending on: ...-python3.13-langchain-1.0.2

langchain 1.0.2 (/nix/store/f3rd6n8vnv7dj0qpr0dyyp1f5anl6ama-python3.13-langchain-1.0.2)
dependency chain:
...depending on: ...-python3.13-langchain-community-0.3.27
...depending on: ...-python3.13-langchain-1.0.2

Package duplicates found in closure. Usually this happens if two
packages depend on different versions of the same dependency.



---

## 5. Additional background errors

### User not trusted (when running build as non-root)



[INFO] You are not trusted by store uri: daemon



This prevented substituters from being used.

### MongoDB being built locally (unfree license)



mongodb is unfree; substituters skipped
these 1 derivations will be built:
/nix/store/...-mongodb-6.x.drv



This significantly increases local build time.

---

# Summary

Several Python dependencies required by `open-webui` fail in their
`checkPhase`, including:

- `langchain`
- `langchain-community`
- `fpdf2`

Additionally, `open-webui` fails due to duplicated `langchain` derivations
during `pythonCatchConflictsPhase`.

These failures prevent `open-webui` from being successfully built on NixOS
without overriding test phases and/or removing conflict hooks.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`

### Notify maintainers

@shivaraj-bh @codgician 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461605
