From: "thanhhoa214" <thanhhoa214@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: (latest - 0.6.25) fails to launch on aarch64-darwin (MacOS M4 chip)
Date: Sun, 07 Sep 2025 04:57:08 +0000
Message-ID: <440824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440824
X-GitHub-Login: thanhhoa214
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I try running `open-webui` on my Mac mini M4 but failed for several days. I thought this PR #438551 could fix the issue, so I wait. Today I run the command again to test but no luck.

### Steps to reproduce

Run
```
nix-shell -p open-webui
```
### Expected behaviour

No error happens when I run the command. Then I can start open-webui UI

### Screenshots

https://github.com/user-attachments/assets/a95271a2-0918-4f64-b6eb-e1e54e3672e9

### Relevant log output
```console
File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/http_aiohttp.py", line 367, in _create_aiohttp_session
    self.session = aiohttp.ClientSession(
error: builder for '/nix/store/6kcqqnhis442i7p8yaps949g6m85w0gg-python3.13-opensearch-py-3.0.0.drv' failed with exit code 1;
       last 25 log lines:
       >     self._callAsync(self.asyncSetUp)
       >   File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/unittest/async_case.py", line 108, in _callAsync
       >     return self._asyncioRunner.run(
       >   File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/runners.py", line 118, in run
       >     return self._loop.run_until_complete(task)
       >   File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/base_events.py", line 712, in run_until_complete
       >     self.run_forever()
       >   File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/base_events.py", line 683, in run_forever
       >     self._run_once()
       >   File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/base_events.py", line 2042, in _run_once
       >     handle._run()
       >   File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/events.py", line 89, in _run
       >     self._context.run(self._callback, *self._args)
       >   File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/test_opensearchpy/test_async/test_server_secured/test_security_plugin.py", line 45, in asyncSetUp
       >     self.client = await get_test_client(
       >   File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/helpers/test.py", line 36, in get_test_client
       >     await client.cluster.health(wait_for_status="yellow")
       >   File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/client/cluster.py", line 129, in health
       >     return await self.transport.perform_request(
       >   File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/transport.py", line 391, in perform_request
       >     status, headers_response, data = await connection.perform_request(
       >   File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/http_aiohttp.py", line 245, in perform_request
       >     await self._create_aiohttp_session()
       >   File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/http_aiohttp.py", line 367, in _create_aiohttp_session
       >     self.session = aiohttp.ClientSession(
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/6rxi3wxakm8mcpf7ygsxliqqa4jhw2d7-source`

### Notify maintainers

@shivaraj-bh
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
GitHub: https://github.com/NixOS/nixpkgs/issues/440824
