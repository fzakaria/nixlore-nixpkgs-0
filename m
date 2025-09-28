From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matter-server: DNS resolution fails
Date: Sun, 28 Sep 2025 22:29:34 +0000
Message-ID: <447020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447020
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`python-matter-server` runs inside its own temporary root filesystem. This root filesystem does not contain `/etc/resolv.conf` (or the `/run/systemd/resolve/stub-resolv.conf` that it points to when using `systemd-resolved`), so DNS lookups fail. This prevents connecting to the DCL to check for matter device firmware updates.

### Steps to reproduce

1. Set `services.matter-server.enable = true;`
2. Add a matter device (using the websocket client or Home Assistant)
3. Check for firmware updates for that matter device (using the websocket client or Home Assistant)

### Expected behaviour

The update check should successfully connect to the DCL API service

### Screenshots

_No response_

### Relevant log output

```console
Sep 28 16:40:29 argon sh[757190]: 2025-09-28 21:40:29.463 (MainThread) ERROR [matter_server.server.client_handler] [281473784017408] Error while handling: check_node_update (node 62): Fetching software versions from DCL for device with vendor id XXXX product id YYYY failed.
Sep 28 16:40:29 argon sh[757190]: Traceback (most recent call last):
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/resolver.py", line 106, in resolve
Sep 28 16:40:29 argon sh[757190]:     resp = await self._resolver.getaddrinfo(
Sep 28 16:40:29 argon sh[757190]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]: aiodns.error.DNSError: (11, 'Could not contact DNS servers')
Sep 28 16:40:29 argon sh[757190]: The above exception was the direct cause of the following exception:
Sep 28 16:40:29 argon sh[757190]: Traceback (most recent call last):
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/connector.py", line 1351, in _create_direct_connection
Sep 28 16:40:29 argon sh[757190]:     hosts = await self._resolve_host(host, port, traces=traces)
Sep 28 16:40:29 argon sh[757190]:             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/connector.py", line 995, in _resolve_host
Sep 28 16:40:29 argon sh[757190]:     return await asyncio.shield(resolved_host_task)
Sep 28 16:40:29 argon sh[757190]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/connector.py", line 1026, in _resolve_host_with_throttle
Sep 28 16:40:29 argon sh[757190]:     addrs = await self._resolver.resolve(host, port, family=self._family)
Sep 28 16:40:29 argon sh[757190]:             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/resolver.py", line 115, in resolve
Sep 28 16:40:29 argon sh[757190]:     raise OSError(None, msg) from exc
Sep 28 16:40:29 argon sh[757190]: OSError: [Errno None] Could not contact DNS servers
Sep 28 16:40:29 argon sh[757190]: The above exception was the direct cause of the following exception:
Sep 28 16:40:29 argon sh[757190]: Traceback (most recent call last):
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/66n7diljxx8wvc59jwdsq4zwbgzawaxv-python3.12-python-matter-server-7.0.1/lib/python3.12/site-packages/matter_server/server/ota/dcl.py", line 103, in check_for_update
Sep 28 16:40:29 argon sh[757190]:     versions = await _get_software_versions(session, vid, pid)
Sep 28 16:40:29 argon sh[757190]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/66n7diljxx8wvc59jwdsq4zwbgzawaxv-python3.12-python-matter-server-7.0.1/lib/python3.12/site-packages/matter_server/server/ota/dcl.py", line 16, in _get_software_versions
Sep 28 16:40:29 argon sh[757190]:     async with session.get(f"/dcl/model/versions/{vid}/{pid}") as response:
Sep 28 16:40:29 argon sh[757190]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/client.py", line 1425, in __aenter__
Sep 28 16:40:29 argon sh[757190]:     self._resp: _RetType = await self._coro
Sep 28 16:40:29 argon sh[757190]:                            ^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/client.py", line 703, in _request
Sep 28 16:40:29 argon sh[757190]:     conn = await self._connector.connect(
Sep 28 16:40:29 argon sh[757190]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/connector.py", line 548, in connect
Sep 28 16:40:29 argon sh[757190]:     proto = await self._create_connection(req, traces, timeout)
Sep 28 16:40:29 argon sh[757190]:             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/connector.py", line 1056, in _create_connection
Sep 28 16:40:29 argon sh[757190]:     _, proto = await self._create_direct_connection(req, traces, timeout)
Sep 28 16:40:29 argon sh[757190]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/rs6w3inkaldns8z7y80cf41r4hk5ncls-python3.12-aiohttp-3.11.15/lib/python3.12/site-packages/aiohttp/connector.py", line 1357, in _create_direct_connection
Sep 28 16:40:29 argon sh[757190]:     raise ClientConnectorDNSError(req.connection_key, exc) from exc
Sep 28 16:40:29 argon sh[757190]: aiohttp.client_exceptions.ClientConnectorDNSError: Cannot connect to host on.dcl.csa-iot.org:443 ssl:default [Could not contact DNS servers]
Sep 28 16:40:29 argon sh[757190]: The above exception was the direct cause of the following exception:
Sep 28 16:40:29 argon sh[757190]: Traceback (most recent call last):
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/66n7diljxx8wvc59jwdsq4zwbgzawaxv-python3.12-python-matter-server-7.0.1/lib/python3.12/site-packages/matter_server/server/client_handler.py", line 197, in _run_handler
Sep 28 16:40:29 argon sh[757190]:     result = await result
Sep 28 16:40:29 argon sh[757190]:              ^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/66n7diljxx8wvc59jwdsq4zwbgzawaxv-python3.12-python-matter-server-7.0.1/lib/python3.12/site-packages/matter_server/server/device_controller.py", line 986, in check_node_update
Sep 28 16:40:29 argon sh[757190]:     update_source, update = await self._check_node_update(node_id)
Sep 28 16:40:29 argon sh[757190]:                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/66n7diljxx8wvc59jwdsq4zwbgzawaxv-python3.12-python-matter-server-7.0.1/lib/python3.12/site-packages/matter_server/server/device_controller.py", line 1091, in _check_node_update
Sep 28 16:40:29 argon sh[757190]:     update_source, update = await check_for_update(
Sep 28 16:40:29 argon sh[757190]:                             ^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/66n7diljxx8wvc59jwdsq4zwbgzawaxv-python3.12-python-matter-server-7.0.1/lib/python3.12/site-packages/matter_server/server/ota/__init__.py", line 50, in check_for_update
Sep 28 16:40:29 argon sh[757190]:     if dcl_update := await dcl.check_for_update(
Sep 28 16:40:29 argon sh[757190]:                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 28 16:40:29 argon sh[757190]:   File "/nix/store/66n7diljxx8wvc59jwdsq4zwbgzawaxv-python3.12-python-matter-server-7.0.1/lib/python3.12/site-packages/matter_server/server/ota/dcl.py", line 138, in check_for_update
Sep 28 16:40:29 argon sh[757190]:     raise UpdateCheckError(
Sep 28 16:40:29 argon sh[757190]: matter_server.common.errors.UpdateCheckError: Fetching software versions from DCL for device with vendor id XXXX product id YYYY failed.
```

### Additional context

I am successfully working around this bug locally by adding `BindReadOnlyPaths=/etc /run` to the systemd service. After that, I can `nsenter` to the service's namespace and `cat /etc/resolv.conf`, and the device firmware update check succeeds.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.6, NixOS, 25.05 (Warbler), 25.05.20250918.d2ed996`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/hic2fp3zlixhc3xkdxy65ispjs6biz69-source`


### Notify maintainers

@leonm1 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447020
