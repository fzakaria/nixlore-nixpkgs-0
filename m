From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.bumble: disable flaky test
Date: Sat, 07 Nov 2026 02:48:32 +0000
Message-ID: <584251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only happened with 48 cores, not with 4.
```
=================================== FAILURES =================================== _______________ test_resync_fails_when_the_reset_is_not_answered _______________

monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffff2f8ff50>

    @requires_pty
    async def test_resync_fails_when_the_reset_is_not_answered(monkeypatch):
        monkeypatch.setattr(serial, 'RESYNC_MAX_TIME', 0.3)
        fake_controller = FakeSerialController(honors_reset=False)
        try:
            loop = asyncio.get_running_loop()
            started_at = loop.time()
            with pytest.raises(common.TransportInitError) as error:
                await asyncio.wait_for(
                    serial.open_serial_transport(f'{fake_controller.path},resync'), 5
                )
            assert loop.time() - started_at >= 0.3
            assert 'did not answer' in str(error.value)

            assert fake_controller.received == bytes(serial.RESYNC_PADDING_SIZE) + HCI_RESET
            await asyncio.sleep(0.1)
>           assert fake_controller.open_count() == 1
E           assert 4 == 1
E            +  where 4 = open_count()
E            +    where open_count = <tests.transport.transport_test.FakeSerialController object at 0x7ffff2cc44d0>.open_count

tests/transport/transport_test.py:515: AssertionError
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584251
base-commit: c24724626628905c83f7f1478a43cfc7adb74404
