From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.telethon
Date: Sun, 24 Aug 2025 22:12:11 +0000
Message-ID: <436591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436591
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `nix build github:nixos/nixpkgs/cd06dcae53ade8da264967f9e944a1d332b0beeb#python3Packages.telethon -L`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
python3.13-telethon> ============================= test session starts ==============================
python3.13-telethon> platform linux -- Python 3.13.6, pytest-8.4.1, pluggy-1.6.0
python3.13-telethon> rootdir: /build/source
python3.13-telethon> configfile: pyproject.toml
python3.13-telethon> plugins: asyncio-1.1.0
python3.13-telethon> asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
python3.13-telethon> collected 33 items / 2 deselected / 31 selected
python3.13-telethon> tests/telethon/client/test_messages.py .                                 [  3%]
python3.13-telethon> tests/telethon/crypto/test_rsa.py ....                                   [ 16%]
python3.13-telethon> tests/telethon/events/test_chataction.py ....                            [ 29%]
python3.13-telethon> tests/telethon/extensions/test_html.py ......                            [ 48%]
python3.13-telethon> tests/telethon/extensions/test_markdown.py ......                        [ 67%]
python3.13-telethon> tests/telethon/test_helpers.py .EE.                                      [ 80%]
python3.13-telethon> tests/telethon/test_pickle.py ....                                       [ 93%]
python3.13-telethon> tests/telethon/test_utils.py .                                           [ 96%]
python3.13-telethon> tests/telethon/tl/test_serialization.py .                                [100%]
python3.13-telethon> ==================================== ERRORS ====================================
python3.13-telethon> _________ ERROR at setup of TestSyncifyAsyncContext.test_sync_acontext _________
python3.13-telethon> file /build/source/tests/telethon/test_helpers.py, line 57
python3.13-telethon>       def test_sync_acontext(self, event_loop):
python3.13-telethon> E       fixture 'event_loop' not found
python3.13-telethon> >       available fixtures: _class_scoped_runner, _function_scoped_runner, _module_scoped_runner, _package_scoped_runner, _session_scoped_runner, cache, capfd, capfdbinary, caplog, capsys, capsysbinary, capteesys, doctest_namespace, event_loop_policy, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
python3.13-telethon> >       use 'pytest --fixtures [testpath]' for help on them.
python3.13-telethon> /build/source/tests/telethon/test_helpers.py:57
python3.13-telethon> ________ ERROR at setup of TestSyncifyAsyncContext.test_async_acontext _________
python3.13-telethon> file /build/source/tests/telethon/test_helpers.py, line 66
python3.13-telethon>       @pytest.mark.asyncio
python3.13-telethon>       async def test_async_acontext(self, event_loop):
python3.13-telethon>           contm = self.NoopContextManager(event_loop)
python3.13-telethon>           assert contm.count == 0
python3.13-telethon>           async with contm:
python3.13-telethon>               assert contm.count == 1
python3.13-telethon>           assert contm.count == 0
python3.13-telethon> E       fixture 'event_loop' not found
python3.13-telethon> >       available fixtures: _class_scoped_runner, _function_scoped_runner, _module_scoped_runner, _package_scoped_runner, _session_scoped_runner, cache, capfd, capfdbinary, caplog, capsys, capsysbinary, capteesys, doctest_namespace, event_loop_policy, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
python3.13-telethon> >       use 'pytest --fixtures [testpath]' for help on them.
python3.13-telethon> /build/source/tests/telethon/test_helpers.py:66
python3.13-telethon> =========================== short test summary info ============================
python3.13-telethon> ERROR tests/telethon/test_helpers.py::TestSyncifyAsyncContext::test_sync_acontext
python3.13-telethon> ERROR tests/telethon/test_helpers.py::TestSyncifyAsyncContext::test_async_acontext
python3.13-telethon> ================== 29 passed, 2 deselected, 2 errors in 1.25s ==================
```

### Additional context

Building from master, not any branch

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.42-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nat/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/3wd8d2j20a5ij99wv9c1jlsbpa5908f5-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/65i985r9vf6jvhcpncj8yvk43851ln08-lix-2.91.3/share`
 - nixpkgs: `/nix/store/ra1d5rmdjp6jwia761ww36jijwn5jpx0-source`

### Notify maintainers

@nyanloutre 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436591
