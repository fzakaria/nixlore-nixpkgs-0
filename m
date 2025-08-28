From: "akunito" <akunito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: i3ipc (Python)
Date: Thu, 28 Aug 2025 08:26:18 +0000
Message-ID: <437058.c3232471734@nixpkgs.nixlore.dev>
In-Reply-To: <437058@nixpkgs.nixlore.dev>
References: <437058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437058#issuecomment-3232471734
X-GitHub-Login: akunito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I think I get the same issue here, I have tried the workaround, but I keep getting the same result

```sh
error: builder for '/nix/store/9pzslak7nadw30afwasddd36yn3wn3mi-python3.13-i3ipc-2.2.1.drv' failed with exit code 1;
       last 25 log lines:
       >   See: https://docs.pytest.org/en/stable/deprecations.html#sync-test-depending-on-async-fixture
       >     warnings.warn(
       >
       > test/aio/test_workspace.py::TestWorkspace::test_workspace
       >   /nix/store/l9wxarvas1jpan9s1l0k1a5mx05g3qj6-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/fixtures.py:1181: PytestRemovedIn9Warning: 'TestWorkspace' requested an async fixture 'i3', with no plugin or hook that handled it. This is usually an error, as pytest does not natively support it. This will turn into an error in pytest 9.
       >   See: https://docs.pytest.org/en/stable/deprecations.html#sync-test-depending-on-async-fixture
       >     warnings.warn(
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
       > ================== 14 failed, 10 passed, 27 warnings in 1.24s ==================
       For full logs, run:
         nix log /nix/store/9pzslak7nadw30afwasddd36yn3wn3mi-python3.13-i3ipc-2.2.1.drv
error: 1 dependencies of derivation '/nix/store/zk0sqnwi5736csgipjx4baj53wivw8yg-python3.13-powerline-2.8.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xdirn2jmqav3qvxy8q5dypgblnqbpnl6-X11-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6br7c79in65pmrm7ymi41b66wrnckpdg-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9lgvjvwb8k4vjgsyaixvhxyvw46xgc5b-steam-1.0.0.83-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qb2fnxk1ad6z51xxmnhy3xc2kf9nr7f1-steam-run-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ll86724qi6v26jgjiadp7wxmg6ngg8b8-xserver.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0aphlp2r71dz82ds59s9703c2kz95mjj-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4kds7lmi283h7fsd8j93s2xxcmhdyb82-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6yrf6chc95pj3ygjr50qxzlbd6lpvfql-xserver-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r4nkbb4hxm0sbk30w65n17nzimhn23gl-nixos-system-nixosaku-25.11.20250827.8a6d542.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/akunito/.dotfiles#nixosConfigurations."system".config.system.build.toplevel' --show-trace --impure --no-link' returned non-zero exit status 1.
```

any idea?
