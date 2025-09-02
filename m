From: "shayanz23" <shayanz23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nwg-panel: dependencies fail to build
Date: Tue, 02 Sep 2025 23:47:03 +0000
Message-ID: <439743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439743
X-GitHub-Login: shayanz23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I added nwg-panel to my environment.systemPackages and tried to rebuild, but it gave this error instead of building and installing:
```
error: builder for '/nix/store/9pzslak7nadw30afwasddd36yn3wn3mi-python3.13-i3ipc-2.2.1.drv' failed with exit code 1;
       last 25 log lines:
       >       sock.sendall(self._pack(message_type, payload))
       >       ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   BrokenPipeError: [Errno 32] Broken pipe
       >
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/aio/test_event_exceptions.py::TestEventExceptions::test_event_exceptions - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_get_bindings_modes.py::TestBindingModes::test_binding_modes - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_get_marks.py::TestGetMarks::test_get_marks - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_output.py::TestOutput::test_output - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_requests.py::TestResquests::test_requests - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_ticks.py::TestTicks::test_tick_event - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_window.py::TestWindow::test_window_event - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_window.py::TestWindow::test_detailed_window_event - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_window.py::TestWindow::test_marks - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_workspace.py::TestWorkspace::test_workspace - Failed: async def functions are not natively supported.
       > ================== 14 failed, 10 passed, 28 warnings in 0.26s ==================
       For full logs, run:
         nix log /nix/store/9pzslak7nadw30afwasddd36yn3wn3mi-python3.13-i3ipc-2.2.1.drv
error: 1 dependencies of derivation '/nix/store/yvr8ddxwy82c5ygl6h4ih0askj6nax4c-nwg-panel-0.10.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p16dxzsmqns98yd99wmfk07n5pk6c61b-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mj9aqmxvv0hifq12l3vdabz3gr1mnh6j-nwg-panel-0.10.12_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8znan5lk5lskqygdbdyhhykymb3028ac-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sw2yk3fafaqls0yqc02ba94lpc2z96s8-nixos-system-theseus-25.11.20250830.d7600c7.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/theseus/nixconfig#nixosConfigurations."theseus".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Steps to reproduce

try installing nwg-panel using any nix method

### Expected behaviour

nwg-panel installs and runs without any errors.

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/9pzslak7nadw30afwasddd36yn3wn3mi-python3.13-i3ipc-2.2.1.drv' failed with exit code 1;
       last 25 log lines:
       >       sock.sendall(self._pack(message_type, payload))
       >       ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   BrokenPipeError: [Errno 32] Broken pipe
       >
       >   Enable tracemalloc to get traceback where the object was allocated.
       >   See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
       >     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/aio/test_event_exceptions.py::TestEventExceptions::test_event_exceptions - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_get_bindings_modes.py::TestBindingModes::test_binding_modes - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_get_config.py::TestGetConfig::test_get_config - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_get_marks.py::TestGetMarks::test_get_marks - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_leaves.py::TestLeaves::test_workspace_leaves - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_output.py::TestOutput::test_output - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_requests.py::TestResquests::test_requests - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_restart.py::TestRestart::test_auto_reconnect - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_scratchpad.py::TestScratchpad::test_scratchpad - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_ticks.py::TestTicks::test_tick_event - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_window.py::TestWindow::test_window_event - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_window.py::TestWindow::test_detailed_window_event - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_window.py::TestWindow::test_marks - Failed: async def functions are not natively supported.
       > FAILED test/aio/test_workspace.py::TestWorkspace::test_workspace - Failed: async def functions are not natively supported.
       > ================== 14 failed, 10 passed, 28 warnings in 0.26s ==================
       For full logs, run:
         nix log /nix/store/9pzslak7nadw30afwasddd36yn3wn3mi-python3.13-i3ipc-2.2.1.drv
error: 1 dependencies of derivation '/nix/store/yvr8ddxwy82c5ygl6h4ih0askj6nax4c-nwg-panel-0.10.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p16dxzsmqns98yd99wmfk07n5pk6c61b-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mj9aqmxvv0hifq12l3vdabz3gr1mnh6j-nwg-panel-0.10.12_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8znan5lk5lskqygdbdyhhykymb3028ac-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sw2yk3fafaqls0yqc02ba94lpc2z96s8-nixos-system-theseus-25.11.20250830.d7600c7.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/theseus/nixconfig#nixosConfigurations."theseus".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/439743
