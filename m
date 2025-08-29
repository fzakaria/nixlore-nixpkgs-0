From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opensearch-py: disable failing async tests
Date: Fri, 29 Aug 2025 21:59:45 +0000
Message-ID: <438356.c3238378478@nixpkgs.nixlore.dev>
In-Reply-To: <438356@nixpkgs.nixlore.dev>
References: <438356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438356#issuecomment-3238378478
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438356`
Commit: `56fb819555180aec76947d69862392ebbf03b55c`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.awswrangler
- python312Packages.awswrangler.dist
- python312Packages.opensearch-py
- python312Packages.opensearch-py.dist
- python313Packages.awswrangler
- python313Packages.awswrangler.dist

  :white_check_mark: 4 packages built:

- parsedmarc
- parsedmarc.dist
- python313Packages.opensearch-py
- python313Packages.opensearch-py.dist

---

Error logs: `aarch64-darwin`

open-webui
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built open_webui-0.6.25-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-open-webui-0.6.25.drv-0/source/dist /private/tmp/nix-build-open-webui-0.6.25.drv-0/source
Unpacking to: unpacked/open_webui-0.6.25...OK
Repacking wheel as ./open_webui-0.6.25-py3-none-any.whl...OK
/private/tmp/nix-build-open-webui-0.6.25.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for open_webui-0.6.25-py3-none-any.whl
  - rapidocr-onnxruntime not installed</pre>

python312Packages.opensearch-py
<pre>
test_opensearchpy/test_async/test_helpers/test_search.py::test_collapse_chaining
  test_opensearchpy/test_async/test_helpers/test_search.py:585: PytestWarning: The test <Function test_collapse_chaining> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via 'pytestmark'.
    def test_collapse_chaining() -> None:

test_opensearchpy/test_connection/test_urllib3_http_connection.py::TestUrllib3HttpConnection::test_uses_no_ca_certs
test_opensearchpy/test_connection/test_urllib3_http_connection.py::TestSignerWithFrozenCredentials::test_uses_no_ca_certs
  /private/tmp/nix-build-python3.12-opensearch-py-3.0.0.drv-0/source/opensearchpy/connection/http_urllib3.py:214: UserWarning: Connecting to https://localhost:9200 using SSL with verify_certs=False is insecure.
    warnings.warn(

test_opensearchpy/test_helpers/test_result.py::test_bucket_keys_get_deserialized
test_opensearchpy/test_helpers/test_result.py::test_bucket_keys_get_deserialized
test_opensearchpy/test_helpers/test_result.py::test_bucket_keys_get_deserialized
  /private/tmp/nix-build-python3.12-opensearch-py-3.0.0.drv-0/source/opensearchpy/helpers/field.py:295: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(data / 1000.0)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_opensearchpy/test_connection/test_urllib3_http_connection.py::TestUrllib3HttpConnection::test_warns_if_using_non_default_ssl_kwargs_with_ssl_context - AssertionError: 1 != 2
= 1 failed, 826 passed, 30 skipped, 11 deselected, 46 warnings in 228.85s (0:03:48) =</pre>

python313Packages.awswrangler
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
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
  File "/nix/store/nadx96iaynbcj5kmgbmv8gc7kaq3idl5-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'hatchling.build'

ERROR Backend 'hatchling.build' is not available.</pre>
