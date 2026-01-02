From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: searxng: SOCKS proxies do not work
Date: Fri, 02 Jan 2026 10:16:24 +0000
Message-ID: <476192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476192
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Using a SOCKS proxy with searxng throws the following error:

`ImportError: Using SOCKS proxy, but the 'socksio' package is not installed. Make sure to install httpx using "pip install httpx[socks]".`

### Steps to reproduce

1. Enable and configure Searx module
2. Add one or more SOCKS proxies to `services.searx.settings.outgoing.proxies."all://:"`
e.g. `[ "socks5://127.0.0.1:1080" ]`
3. Search anything on your searxng instance
4. Error shows up on the logs

### Expected behaviour

SOCKS proxies should work

### Screenshots

_No response_

### Relevant log output
```console
Jan 02 10:56:32 asiyah searxng-run[1427581]: 2026-01-02 10:56:32,628 WARNING:searx.engines.wikidata: ErrorContext('searx/search/processors/online.py', 210, 'response = req(params["url"], **request_args)  # pyright: ignore[reportArgumentType]', 'ImportError', None, ()) False
Jan 02 10:56:32 asiyah searxng-run[1427581]: 2026-01-02 10:56:32,628 ERROR:searx.engines.wikidata: exception : Using SOCKS proxy, but the 'socksio' package is not installed. Make sure to install httpx using "pip install httpx[socks]".
Jan 02 10:56:32 asiyah searxng-run[1427581]: Traceback (most recent call last):
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/search/processors/online.py", line 256, in search
Jan 02 10:56:32 asiyah searxng-run[1427581]:     search_results = self._search_basic(query, params)
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/search/processors/online.py", line 238, in _search_basic
Jan 02 10:56:32 asiyah searxng-run[1427581]:     response = self._send_http_request(params)
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/search/processors/online.py", line 210, in _send_http_request
Jan 02 10:56:32 asiyah searxng-run[1427581]:     response = req(params["url"], **request_args)  # pyright: ignore[reportArgumentType]
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/network/__init__.py", line 189, in post
Jan 02 10:56:32 asiyah searxng-run[1427581]:     return request('post', url, data=data, **kwargs)
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/network/__init__.py", line 106, in request
Jan 02 10:56:32 asiyah searxng-run[1427581]:     return future.result(timeout)
Jan 02 10:56:32 asiyah searxng-run[1427581]:            ~~~~~~~~~~~~~^^^^^^^^^
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/concurrent/futures/_base.py", line 456, in result
Jan 02 10:56:32 asiyah searxng-run[1427581]:     return self.__get_result()
Jan 02 10:56:32 asiyah searxng-run[1427581]:            ~~~~~~~~~~~~~~~~~^^
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
Jan 02 10:56:32 asiyah searxng-run[1427581]:     raise self._exception
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/network/network.py", line 304, in request
Jan 02 10:56:32 asiyah searxng-run[1427581]:     return await self.call_client(False, method, url, **kwargs)
Jan 02 10:56:32 asiyah searxng-run[1427581]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/network/network.py", line 278, in call_client
Jan 02 10:56:32 asiyah searxng-run[1427581]:     client = await self.get_client(**kwargs_clients)
Jan 02 10:56:32 asiyah searxng-run[1427581]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/network/network.py", line 198, in get_client
Jan 02 10:56:32 asiyah searxng-run[1427581]:     client = new_client(
Jan 02 10:56:32 asiyah searxng-run[1427581]:         self.enable_http,
Jan 02 10:56:32 asiyah searxng-run[1427581]:     ...<9 lines>...
Jan 02 10:56:32 asiyah searxng-run[1427581]:         hook_log_response,
Jan 02 10:56:32 asiyah searxng-run[1427581]:     )
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/network/client.py", line 190, in new_client
Jan 02 10:56:32 asiyah searxng-run[1427581]:     mounts[pattern] = get_transport(verify, enable_http2, local_address, proxy_url, limit, retries)
Jan 02 10:56:32 asiyah searxng-run[1427581]:                       ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/2icfw3mf3f4835xmrvaqd6jhjgva05m9-searxng-0-unstable-2025-11-25/lib/python3.13/site-packages/searx/network/client.py", line 149, in get_transport
Jan 02 10:56:32 asiyah searxng-run[1427581]:     return httpx.AsyncHTTPTransport(
Jan 02 10:56:32 asiyah searxng-run[1427581]:            ~~~~~~~~~~~~~~~~~~~~~~~~^
Jan 02 10:56:32 asiyah searxng-run[1427581]:         # pylint: disable=protected-access
Jan 02 10:56:32 asiyah searxng-run[1427581]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 02 10:56:32 asiyah searxng-run[1427581]:     ...<5 lines>...
Jan 02 10:56:32 asiyah searxng-run[1427581]:         retries=retries,
Jan 02 10:56:32 asiyah searxng-run[1427581]:         ^^^^^^^^^^^^^^^^
Jan 02 10:56:32 asiyah searxng-run[1427581]:     )
Jan 02 10:56:32 asiyah searxng-run[1427581]:     ^
Jan 02 10:56:32 asiyah searxng-run[1427581]:   File "/nix/store/3vg9crbp6bk8id5jvgmkqyaacg52icbc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/default.py", line 335, in __init__
Jan 02 10:56:32 asiyah searxng-run[1427581]:     raise ImportError(
Jan 02 10:56:32 asiyah searxng-run[1427581]:     ...<2 lines>...
Jan 02 10:56:32 asiyah searxng-run[1427581]:     ) from None
Jan 02 10:56:32 asiyah searxng-run[1427581]: ImportError: Using SOCKS proxy, but the 'socksio' package is not installed. Make sure to install httpx using "pip install httpx[socks]".
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62-xanmod1, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /etc/nix/substituter-switcher.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@SuperSandro2000 @999eagle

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476192
