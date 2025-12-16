From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pantalaimon: builder failed with exit code 1
Date: Tue, 16 Dec 2025 17:10:33 +0000
Message-ID: <471407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471407
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

in addition to the open CVEs (which cannot be fixed here, I know) the package unfortunately does not even build anymore.

### Steps to reproduce

`NIXPKGS_ALLOW_INSECURE=1 nix-shell -p pantalaimon`

### Expected behaviour

pantalaimon builds without errors

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/inbcd4v78jf8430bilcnbf1yvw1p5c4c-pantalaimon-0.10.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3vfldpn0axkjnapc75pld6841vy1cnd4-pantalaimon-0.10.6
         /nix/store/fvn7bf0iml4ydrpjbh60hmmb4c4ig55z-pantalaimon-0.10.6-dist
       Last 25 log lines:
       >
       > tests/proxy_test.py::TestClass::tests_server_devices_update
       >   /nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/fixtures.py:1182: PytestRemovedIn9Warning: 'tests_server_devices_update' requested an async fixture 'pan_proxy_server', with no plugin or hook that handled it. This is usually an error, as pytest does not natively support it. This will turn into an error in pytest 9.
       >   See: https://docs.pytest.org/en/stable/deprecations.html#sync-test-depending-on-async-fixture
       >     warnings.warn(
       >
       > tests/proxy_test.py::TestClass::tests_server_devices_update
       >   /nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/fixtures.py:1182: PytestRemovedIn9Warning: 'tests_server_devices_update' requested an async fixture 'running_proxy', with no plugin or hook that handled it. This is usually an error, as pytest does not natively support it. This will turn into an error in pytest 9.
       >   See: https://docs.pytest.org/en/stable/deprecations.html#sync-test-depending-on-async-fixture
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/pan_client_test.py::TestClass::test_login - Failed: async def functions are not natively supported.
       > FAILED tests/pan_client_test.py::TestClass::test_start_loop - Failed: async def functions are not natively supported.
       > FAILED tests/pan_client_test.py::TestClass::test_history_fetching_tasks - Failed: async def functions are not natively supported.
       > FAILED tests/pan_client_test.py::TestClass::test_history_fetching_resume - Failed: async def functions are not natively supported.
       > FAILED tests/pan_client_test.py::TestClass::test_room_key_on_client_sync_stream - Failed: async def functions are not natively supported.
       > FAILED tests/proxy_test.py::TestClass::test_daemon_start - Failed: async def functions are not natively supported.
       > FAILED tests/proxy_test.py::TestClass::test_pan_client_sync - Failed: async def functions are not natively supported.
       > FAILED tests/proxy_test.py::TestClass::test_pan_client_keys_upload - Failed: async def functions are not natively supported.
       > FAILED tests/proxy_test.py::TestClass::test_server_users_update - Failed: async def functions are not natively supported.
       > FAILED tests/proxy_test.py::TestClass::tests_server_devices_update - Failed: async def functions are not natively supported.
       > FAILED tests/store_test.py::TestClass::test_new_indexstore - Failed: async def functions are not natively supported.
       > ================== 11 failed, 6 passed, 12 warnings in 4.44s ===================
       For full logs, run:
         nix-store -l /nix/store/inbcd4v78jf8430bilcnbf1yvw1p5c4c-pantalaimon-0.10.6.drv
```

### Additional context

tested on two machines

### System metadata

actual system:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-4-pve, NixOS, 25.05 (Warbler), 25.05.813558.d2b1213bf5ec`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/cyhkpcc06gv501j5780x3spgwk5d8blw-nixos-25.11/nixos`

test system:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.1571.28bb483c11a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/0pzbl3lmjrqns9jdbxlx7kpm7q22d9pk-nixos-25.11/nixos`

### Notify maintainers

@Valodim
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
GitHub: https://github.com/NixOS/nixpkgs/issues/471407
