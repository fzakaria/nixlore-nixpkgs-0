From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paho-mqtt: use upstream patch for generating SSL certs
Date: Fri, 17 Jul 2026 10:29:44 +0000
Message-ID: <542657.c5002137576@nixpkgs.nixlore.dev>
In-Reply-To: <542657@nixpkgs.nixlore.dev>
References: <542657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542657#issuecomment-5002137576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra's builder still errors out:
```
==================================== ERRORS ====================================
________________ ERROR at teardown of test_01_unpwd_unicode_set ________________

    def fin():
        stop_process(proc)
        if proc.returncode != expected_returncode:
>           raise RuntimeError(f"Client {name} exited with code {proc.returncode}, expected {expected_returncode}")
E           RuntimeError: Client 01-unpwd-unicode-set.py exited with code -2, expected 0

tests/lib/conftest.py:79: RuntimeError
----------------------------- Captured stderr call -----------------------------
/build/source/tests/lib/clients/01-unpwd-unicode-set.py:6: DeprecationWarning: Callback API version 1 is deprecated, update to latest version
  mqttc = mqtt.Client(mqtt.CallbackAPIVersion.VERSION1, "01-unpwd-unicode-set")
--------------------------- Captured stderr teardown ---------------------------
Traceback (most recent call last):
  File "/build/source/tests/lib/clients/01-unpwd-unicode-set.py", line 11, in <module>
    mqttc.connect("localhost", get_test_server_port())
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 1435, in connect
    return self.reconnect()
           ~~~~~~~~~~~~~~^^
  File "/nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 1604, in reconnect
    return self._send_connect(self._keepalive)
           ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 3586, in _send_connect
    return self._packet_queue(command, packet, 0, 0)
           ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 3805, in _packet_queue
    return self.loop_write()
           ~~~~~~~~~~~~~~~^^
  File "/nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 2143, in loop_write
    if self.want_write():
       ~~~~~~~~~~~~~~~^^
  File "/nix/store/rxhpbn0l7mkggidv4wp8v9zmgkfg8nvl-python3.14-paho-mqtt-2.1.0/lib/python3.14/site-packages/paho/mqtt/client.py", line 2148, in want_write
    def want_write(self) -> bool:
    
KeyboardInterrupt
=========================== short test summary info ============================
XFAIL tests/lib/test_03_publish_fill_inflight.py::test_03_publish_fill_inflight
====== 161 passed, 1 deselected, 1 xfailed, 1 error in 131.23s (0:02:11) =======
```
