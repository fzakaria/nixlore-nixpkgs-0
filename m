From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: fix deprecated pytestFlagsArray flag
Date: Fri, 01 May 2026 14:41:40 +0000
Message-ID: <515474.c4359825716@nixpkgs.nixlore.dev>
In-Reply-To: <515474@nixpkgs.nixlore.dev>
References: <515474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515474#issuecomment-4359825716
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515474`
Commit: [`3b99d45c86c5b2dcc42fd7f76b89545d1eabdd1a`](https://github.com/NixOS/nixpkgs/commit/3b99d45c86c5b2dcc42fd7f76b89545d1eabdd1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b99d45c86c5b2dcc42fd7f76b89545d1eabdd1a..pull/515474/head))
Merge: [`8fd130dbd8a3d034e0b5b7459935794b111e48b2`](https://github.com/NixOS/nixpkgs/commit/8fd130dbd8a3d034e0b5b7459935794b111e48b2)

Logs: https://github.com/codgician/nixpkgs-review-gha/actions/runs/25216317548

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 16 packages built:

- open-webui
- open-webui.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 6 packages built:

- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

---

Error logs: `aarch64-linux`

python313Packages.primp
<pre>
    def test_module_files_per_request(self, test_server: str) -&gt; None:
        &quot;&quot;&quot;Test per-request files on module function.&quot;&quot;&quot;
        base_url = test_server

        # Create a temporary file
        with tempfile.NamedTemporaryFile(mode=&quot;w&quot;, suffix=&quot;.txt&quot;, delete=False) as f:
            f.write(&quot;This is test file content&quot;)
            temp_path = f.name

        try:
&gt;           response = primp.post(f&quot;{base_url}/post&quot;, files={&quot;file&quot;: temp_path})
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E           primp.RequestError: (&#x27;error sending request for url (http://127.0.0.1:45897/post)&#x27;, &#x27;http://127.0.0.1:45897/post&#x27;)

crates/primp-python/tests/test_request_params.py:609: RequestError
=========================== short test summary info ============================
FAILED crates/primp-python/tests/test_request_params.py::TestRequestFiles::test_sync_client_files_per_request - primp.RequestError: (&#x27;error sending request for url (http://127.0.0.1:45897...
FAILED crates/primp-python/tests/test_request_params.py::TestRequestFiles::test_module_files_per_request - primp.RequestError: (&#x27;error sending request for url (http://127.0.0.1:45897...
======================== 2 failed, 352 passed in 4.22s =========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

---

Error logs: `aarch64-darwin`

python313Packages.primp
<pre>Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/3a4r18297llqnkg9kzbxzrvxkwls2fbl-source
source root is source
Executing cargoSetupPostUnpackHook
consumeEntire(): ERROR: Input null bytes, won&#x27;t process</pre>
