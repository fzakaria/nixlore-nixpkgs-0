From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: fix build by cherrypicking upstream fix commit
Date: Fri, 29 Aug 2025 23:38:05 +0000
Message-ID: <437778.c3238715338@nixpkgs.nixlore.dev>
In-Reply-To: <437778@nixpkgs.nixlore.dev>
References: <437778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437778#issuecomment-3238715338
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437778`
Commit: `fc07cb429368eb276b15ff17a61889512214f2fd`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- open-webui
- open-webui.dist
- parsedmarc
- parsedmarc.dist
- python312Packages.awswrangler
- python312Packages.awswrangler.dist
- python313Packages.awswrangler
- python313Packages.awswrangler.dist
- python313Packages.opensearch-py
- python313Packages.opensearch-py.dist

  :white_check_mark: 2 packages built:

- python312Packages.opensearch-py
- python312Packages.opensearch-py.dist

---

Error logs: `aarch64-darwin`

python312Packages.awswrangler
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/x4mb2blmclhwpbh2qxsx207vnfqhpb3v-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import 'hatchling.build'

ERROR Backend 'hatchling.build' is not available.</pre>

python313Packages.opensearch-py
<pre>  File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/base_events.py", line 712, in run_until_complete
    self.run_forever()
  File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/base_events.py", line 683, in run_forever
    self._run_once()
  File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/base_events.py", line 2042, in _run_once
    handle._run()
  File "/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/asyncio/events.py", line 89, in _run
    self._context.run(self._callback, *self._args)
  File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/test_opensearchpy/test_async/test_server_secured/test_security_plugin.py", line 45, in asyncSetUp
    self.client = await get_test_client(
  File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/helpers/test.py", line 36, in get_test_client
    await client.cluster.health(wait_for_status="yellow")
  File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/client/cluster.py", line 129, in health
    return await self.transport.perform_request(
  File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/transport.py", line 391, in perform_request
    status, headers_response, data = await connection.perform_request(
  File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/http_aiohttp.py", line 245, in perform_request
    await self._create_aiohttp_session()
  File "/private/tmp/nix-build-python3.13-opensearch-py-3.0.0.drv-0/source/opensearchpy/_async/http_aiohttp.py", line 367, in _create_aiohttp_session
    self.session = aiohttp.ClientSession(</pre>
