From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paho-mqtt: regenerate certificates for tests
Date: Thu, 16 Jul 2026 11:31:19 +0000
Message-ID: <541855.c4991316283@nixpkgs.nixlore.dev>
In-Reply-To: <541855@nixpkgs.nixlore.dev>
References: <541855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541855#issuecomment-4991316283
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix flake check` on my flake that requires paho-mqtt (because home assistant) a bunch of times and got these failures:

Run 1:
```bash
error: build of '/nix/store/6r6y45diqw0qd570nq6zc70xybdy1zqr-python3.14-paho-mqtt-2.1.0.drv^*' failed: Cannot build '/nix/store/6r6y45diqw0qd570nq6zc70xybdy1zqr-python3.14-paho-mqtt-2.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/inqm9nfs2fhafag0c94nh3kphlgdnxax-python3.14-paho-mqtt-2.1.0-dist
         /nix/store/sbj26lca8mgrvgfwmzgmbxd28vnsbiz8-python3.14-paho-mqtt-2.1.0
       Last 25 log lines:
       > /build/source/tests/lib/clients/08-ssl-fake-cacert.py:13: DeprecationWarning: Callback API version 1 is deprecated, update to latest version
       >   mqttc = mqtt.Client(mqtt.CallbackAPIVersion.VERSION1, "08-ssl-fake-cacert")
       > --------------------------- Captured stderr teardown ---------------------------
       > Traceback (most recent call last):
       >   File "/build/source/tests/lib/clients/08-ssl-fake-cacert.py", line 23, in <module>
       >     mqttc.connect("localhost", get_test_server_port())
       >     ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/sbj26lca8mgrvgfwmzgmbxd28vnsbiz8-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 1435, in connect
       >     return self.reconnect()
       >            ~~~~~~~~~~~~~~^^
       >   File "/nix/store/sbj26lca8mgrvgfwmzgmbxd28vnsbiz8-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 1598, in reconnect
       >     self._sock = self._create_socket()
       >                  ~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/sbj26lca8mgrvgfwmzgmbxd28vnsbiz8-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 4612, in _create_socket
       >     sock = self._ssl_wrap_socket(sock)
       >   File "/nix/store/sbj26lca8mgrvgfwmzgmbxd28vnsbiz8-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 4671, in _ssl_wrap_socket
       >     ssl_sock.do_handshake()
       >     ~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/ssl.py", line 1372, in do_handshake
       >     self._sslobj.do_handshake()
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~^^
       > KeyboardInterrupt
       > =========================== short test summary info ============================
       > XFAIL tests/lib/test_03_publish_fill_inflight.py::test_03_publish_fill_inflight
       > ====== 161 passed, 1 deselected, 1 xfailed, 2 errors in 129.14s (0:02:09) ======
       For full logs, run:
         nix log /nix/store/6r6y45diqw0qd570nq6zc70xybdy1zqr-python3.14-paho-mqtt-2.1.0.drv
```
Run 2:
```bash
error: build of '/nix/store/6r6y45diqw0qd570nq6zc70xybdy1zqr-python3.14-paho-mqtt-2.1.0.drv^*' failed: Cannot build '/nix/store/6r6y45diqw0qd570nq6zc70xybdy1zqr-python3.14-paho-mqtt-2.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/inqm9nfs2fhafag0c94nh3kphlgdnxax-python3.14-paho-mqtt-2.1.0-dist
         /nix/store/sbj26lca8mgrvgfwmzgmbxd28vnsbiz8-python3.14-paho-mqtt-2.1.0
       Last 25 log lines:
       >             suback_packet = paho_test.gen_unsuback(mid=3)
       >             count = fake_broker.send_packet(suback_packet)
       >             assert count  # Check connection was not closed
       >             assert count == len(suback_packet)
       >     
       >             disconnect_packet = paho_test.gen_disconnect()
       >             fake_broker.expect_packet("disconnect", disconnect_packet)
       >     
       > >           assert callback_called == [
       >                 "on_connect",
       >                 "on_subscribe",
       >                 "on_publish",
       >                 "on_message",
       >                 "on_unsubscribe",
       >                 "on_disconnect",
       >             ]
       > E           AssertionError: assert ['on_connect'..._unsubscribe'] == ['on_connect'...n_disconnect']
       > E             
       > E             Right contains one more item: 'on_disconnect'
       > E             Use -v to get more diff
       >
       > tests/test_client.py:1007: AssertionError
       > =========================== short test summary info ============================
       > XFAIL tests/lib/test_03_publish_fill_inflight.py::test_03_publish_fill_inflight
       > ====== 1 failed, 160 passed, 1 deselected, 1 xfailed in 130.66s (0:02:10) ======
       For full logs, run:
         nix log /nix/store/6r6y45diqw0qd570nq6zc70xybdy1zqr-python3.14-paho-mqtt-2.1.0.drv
```
Run 3: Build succeeded
