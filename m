From: "DutchGerman" <DutchGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jsonschema-rs: 0.39.0 -> 0.46.5
Date: Fri, 22 May 2026 10:42:03 +0000
Message-ID: <522966.r4344750421@nixpkgs.nixlore.dev>
In-Reply-To: <522966@nixpkgs.nixlore.dev>
References: <522966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522966#pullrequestreview-4344750421
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522966`
Commit: `6ec807e7d95da71af8ad7b9d5490b914f5a44d6a`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.jsonschema-rs
- python313Packages.jsonschema-rs.dist
- python314Packages.jsonschema-rs
- python314Packages.jsonschema-rs.dist

---

Error logs: `x86_64-linux`

python313Packages.jsonschema-rs
<pre>__________________________ test_http_timeout_triggers __________________________

slow_server = <function slow_server.<locals>.start at 0x7ffff4954540>

    def test_http_timeout_triggers(slow_server):
        # Server delays 2 seconds, but we set timeout to 0.5 seconds
        base_url = slow_server(delay_seconds=2)
        schema = {"$ref": f"{base_url}/schema.json"}
        opts = HttpOptions(timeout=0.5)
        with pytest.raises(ValidationError, match="error sending request"):
>           validator_for(schema, http_options=opts)
E           RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error

crates/jsonschema-py/tests-py/test_http_options.py:223: RuntimeError
=========================== short test summary info ============================
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_options_with_validator_for - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_options_with_is_valid - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_fetch_schema - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_timeout_triggers - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
================== 4 failed, 515 passed, 1 xfailed in 20.33s ===================</pre>

python314Packages.jsonschema-rs
<pre>__________________________ test_http_timeout_triggers __________________________

slow_server = <function slow_server.<locals>.start at 0x7fffefeda820>

    def test_http_timeout_triggers(slow_server):
        # Server delays 2 seconds, but we set timeout to 0.5 seconds
        base_url = slow_server(delay_seconds=2)
        schema = {"$ref": f"{base_url}/schema.json"}
        opts = HttpOptions(timeout=0.5)
        with pytest.raises(ValidationError, match="error sending request"):
>           validator_for(schema, http_options=opts)
E           RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error

crates/jsonschema-py/tests-py/test_http_options.py:223: RuntimeError
=========================== short test summary info ============================
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_options_with_validator_for - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_options_with_is_valid - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_fetch_schema - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
FAILED crates/jsonschema-py/tests-py/test_http_options.py::test_http_timeout_triggers - RuntimeError: Failed to configure HTTP options: Failed to build HTTP client: builder error
================== 4 failed, 515 passed, 1 xfailed in 21.29s ===================</pre>

---

Digging into this, it seems that those test use `reqwest`, which expects `SSL_CERT_FILE` to exists. `pyreqwest` has a simular setup and solves this be exposing this env variable in a precheck https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyreqwest/default.nix#L60-L64

Suggestion:
```nix
  preCheck = ''
    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
  '';
```
With that change it build for me:
```
python3.13-jsonschema-rs> ======================= 519 passed, 1 xfailed in 21.91s ========================
python3.13-jsonschema-rs> Finished executing pytestCheckPhase
```
