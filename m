From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bumble: 0.0.234 -> 0.0.236
Date: Wed, 28 Oct 2026 18:38:38 +0000
Message-ID: <579927.c6477462233@nixpkgs.nixlore.dev>
In-Reply-To: <579927@nixpkgs.nixlore.dev>
References: <579927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579927#issuecomment-6477462233
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to consistently fail for me on aarch64:
```
   qb | python3.14-bumble> =================================== FAILURES ===================================
   qb | python3.14-bumble> _______________ test_resync_fails_when_the_reset_is_not_answered _______________
   qb | python3.14-bumble> monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0xfffff1153e00>
   qb | python3.14-bumble>     @requires_pty
   qb | python3.14-bumble>     async def test_resync_fails_when_the_reset_is_not_answered(monkeypatch):
   qb | python3.14-bumble>         monkeypatch.setattr(serial, 'RESYNC_MAX_TIME', 0.3)
   qb | python3.14-bumble>         fake_controller = FakeSerialController(honors_reset=False)
   qb | python3.14-bumble>         try:
   qb | python3.14-bumble>             loop = asyncio.get_running_loop()
   qb | python3.14-bumble>             started_at = loop.time()
   qb | python3.14-bumble>             with pytest.raises(common.TransportInitError) as error:
   qb | python3.14-bumble>                 await asyncio.wait_for(
   qb | python3.14-bumble>                     serial.open_serial_transport(f'{fake_controller.path},resync'), 5
   qb | python3.14-bumble>                 )
   qb | python3.14-bumble>             assert loop.time() - started_at >= 0.3
   qb | python3.14-bumble>             assert 'did not answer' in str(error.value)
   qb | python3.14-bumble>
   qb | python3.14-bumble>             assert fake_controller.received == bytes(serial.RESYNC_PADDING_SIZE) + HCI_RESET
   qb | python3.14-bumble>             await asyncio.sleep(0.1)
   qb | python3.14-bumble> >           assert fake_controller.open_count() == 1
   qb | python3.14-bumble> E           assert 4 == 1
   qb | python3.14-bumble> E            +  where 4 = open_count()
   qb | python3.14-bumble> E            +    where open_count = <tests.transport.transport_test.FakeSerialController object at 0xfffff2b557f0>.open_count
   qb | python3.14-bumble> tests/transport/transport_test.py:515: AssertionError
   qb | python3.14-bumble> ------------------------------ Captured log call -------------------------------
   qb | python3.14-bumble> WARNING  bumble.transport.serial:serial.py:202 could not assert DTR: [Errno 25] Inappropriate ioctl for device
```
