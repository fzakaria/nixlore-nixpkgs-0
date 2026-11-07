From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bumble: disable flaky test
Date: Sat, 07 Nov 2026 02:48:33 +0000
Message-ID: <584251.patch.5e16997e9475@nixpkgs.nixlore.dev>
In-Reply-To: <584251@nixpkgs.nixlore.dev>
References: <584251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584251/commits/5e16997e9475a8b971ca77838665bd7a46db1016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

=================================== FAILURES ===================================
_______________ test_resync_fails_when_the_reset_is_not_answered _______________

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
---
 pkgs/development/python-modules/bumble/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bumble/default.nix b/pkgs/development/python-modules/bumble/default.nix
index 1a2e4eeacbe3..26653992d848 100644
--- a/pkgs/development/python-modules/bumble/default.nix
+++ b/pkgs/development/python-modules/bumble/default.nix
@@ -83,6 +83,8 @@ buildPythonPackage (finalAttrs: {
     # tests require networking
     "test_android_netsim_connection"
     "test_open_transport_with_metadata"
+    # flaky on higher core counts
+    "test_resync_fails_when_the_reset_is_not_answered"
   ];
 
   meta = {
