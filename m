From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Wed, 27 Aug 2025 15:51:36 +0000
Message-ID: <437531.c3228761767@nixpkgs.nixlore.dev>
In-Reply-To: <437531@nixpkgs.nixlore.dev>
References: <437531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437531#issuecomment-3228761767
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing with the following:
```bash
qemu-system-x86_64 -qmp unix:qmp.sock,server=on,wait=off -name test-vm
```
and excuting this script from the docs:
```py
import asyncio
from qemu.qmp import QMPClient

async def main():
    qmp = QMPClient('test-vm')
    await qmp.connect('qmp.sock')

    res = await qmp.execute('query-status')
    print(f"VM status: {res['status']}")

    await qmp.disconnect()

asyncio.run(main())
```
after building a python env using this nix expression:
```bash
nix-build -E '
  { pythonVersion, pythonPackages, remote }:
  let
    parts = builtins.split ":" remote;
    owner = builtins.elemAt parts 0;
    branch = builtins.elemAt parts 2;
    pkgs = import (fetchTarball {
      url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
    }) {};
    python = pkgs."python${pythonVersion}";
  in
    python.withPackages (p: builtins.map (name: p.${name}) pythonPackages)
' \
  --argstr pythonVersion "313" \
  --argstr remote "brianmcgillion:add-qemu-qmp" \
  --arg pythonPackages '["qemu-qmp"]'
```
Hitting the following traceback:
```
Traceback (most recent call last):
  File "/nix/store/5rx05abb3hridy1da1zn9c1pdnr4cvzn-python3-3.13.6-env/lib/python3.13/site-packages/qemu/qmp/protocol.py", line 462, in _session_guard
    yield
  File "/nix/store/5rx05abb3hridy1da1zn9c1pdnr4cvzn-python3-3.13.6-env/lib/python3.13/site-packages/qemu/qmp/protocol.py", line 415, in connect
    await self._do_connect(address, ssl)
  File "/nix/store/5rx05abb3hridy1da1zn9c1pdnr4cvzn-python3-3.13.6-env/lib/python3.13/site-packages/qemu/qmp/protocol.py", line 684, in _do_connect
    self._reader, self._writer = await connect
                                 ^^^^^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/streams.py", line 97, in open_unix_connection
    transport, _ = await loop.create_unix_connection(
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        lambda: protocol, path, **kwds)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/unix_events.py", line 263, in create_unix_connection
    await self.sock_connect(sock, path)
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/selector_events.py", line 641, in sock_connect
    return await fut
           ^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/selector_events.py", line 649, in _sock_connect
    sock.connect(address)
    ~~~~~~~~~~~~^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/home/sigmanificient/repos/nixpkgs/a.py", line 13, in <module>
    asyncio.run(main())
    ~~~~~~~~~~~^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/runners.py", line 195, in run
    return runner.run(main)
           ~~~~~~~~~~^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/asyncio/base_events.py", line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File "/home/sigmanificient/repos/nixpkgs/a.py", line 6, in main
    await qmp.connect('qmp.sock')
  File "/nix/store/5rx05abb3hridy1da1zn9c1pdnr4cvzn-python3-3.13.6-env/lib/python3.13/site-packages/qemu/qmp/protocol.py", line 173, in _async_wrapper
    return await func(proto, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5rx05abb3hridy1da1zn9c1pdnr4cvzn-python3-3.13.6-env/lib/python3.13/site-packages/qemu/qmp/protocol.py", line 414, in connect
    async with self._session_guard('Failed to establish connection'):
               ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/contextlib.py", line 235, in __aexit__
    await self.gen.athrow(value)
  File "/nix/store/5rx05abb3hridy1da1zn9c1pdnr4cvzn-python3-3.13.6-env/lib/python3.13/site-packages/qemu/qmp/protocol.py", line 493, in _session_guard
    raise ConnectError(emsg, err) from err
qemu.qmp.protocol.ConnectError: Failed to establish connection: [Errno 2] No such file or directory
```
@brianmcgillion can you look into this?
