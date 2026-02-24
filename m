From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.jupytext
Date: Tue, 24 Feb 2026 11:02:39 +0000
Message-ID: <493624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493624
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build against `master`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322416039

### Relevant log output

```console
=================================== FAILURES ===================================
_ test_async_and_sync_files_are_in_sync[/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/async_contentsmanager.py-/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/sync_contentsmanager.py] _
[gw1] linux -- Python 3.13.12 /nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python3.13

async_file = '/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/async_contentsmanager.py'
sync_file = '/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/sync_contentsmanager.py'

    @pytest.mark.parametrize(
        "async_file, sync_file",
        [
            (async_contentsmanager_file, sync_contentsmanager_file),
            (async_pairs_file, sync_pairs_file),
        ],
    )
    def test_async_and_sync_files_are_in_sync(async_file, sync_file):
        async_code = Path(async_file).read_text()
        sync_code = generate_sync_code_from_async_code(async_code)
    
        actual_sync_code = Path(sync_file).read_text()
        try:
>           assert actual_sync_code == sync_code
E           assert '"""\nThis fi...\n        )\n' == '"""\nThis fi...ntsManager)\n'
E             
E             Skipping 1523 identical leading characters in diff, use -v to show
E             + tsManager(
E             - tsManager(base_contents_manager_class, JupytextConfiguration):
E             ? ^^^^^^^^^^                                                  --
E             +         base_contents_manager_class, JupytextConfiguration
E             ? ^^^^^^^^...
E             
E             ...Full output truncated (798 lines hidden), use '-vv' to show

tests/functional/contents_manager/test_async_and_sync_contents_manager_are_in_sync.py:52: AssertionError
_ test_async_and_sync_files_are_in_sync[/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/async_pairs.py-/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/sync_pairs.py] _
[gw1] linux -- Python 3.13.12 /nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python3.13

async_file = '/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/async_pairs.py'
sync_file = '/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/sync_pairs.py'

    @pytest.mark.parametrize(
        "async_file, sync_file",
        [
            (async_contentsmanager_file, sync_contentsmanager_file),
            (async_pairs_file, sync_pairs_file),
        ],
    )
    def test_async_and_sync_files_are_in_sync(async_file, sync_file):
        async_code = Path(async_file).read_text()
        sync_code = generate_sync_code_from_async_code(async_code)
    
        actual_sync_code = Path(sync_file).read_text()
        try:
>           assert actual_sync_code == sync_code
E           assert '"""\nThis fi...eturn_value\n' == '"""\nThis fi...eturn_value\n'
E             
E             Skipping 1190 identical leading characters in diff, use -v to show
E             + h_outputs(
E             - h_outputs(notebook, notebook_with_outputs, fmt=inputs.fmt)
E             ? ^^^^^^^^^^                                               -
E             +         notebook, notebook_with_outputs, fmt=inputs.fmt
E             ? ^^^^^^^^...
E             
E             ...Full output truncated (46 lines hidden), use '-vv' to show

tests/functional/contents_manager/test_async_and_sync_contents_manager_are_in_sync.py:52: AssertionError
=========================== short test summary info ============================
FAILED tests/functional/contents_manager/test_async_and_sync_contents_manager_are_in_sync.py::test_async_and_sync_files_are_in_sync[/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/async_contentsmanager.py-/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/sync_contentsmanager.py] - assert '"""\nThis fi...\n        )\n' == '"""\nThis fi...ntsManager)\n'
FAILED tests/functional/contents_manager/test_async_and_sync_contents_manager_are_in_sync.py::test_async_and_sync_files_are_in_sync[/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/async_pairs.py-/nix/store/apq353m0kwj2kmdjnvfvnkdkacnvjiwi-python3.13-jupytext-1.18.1/lib/python3.13/site-packages/jupytext/sync_pairs.py] - assert '"""\nThis fi...eturn_value\n' == '"""\nThis fi...eturn_value\n'
=========== 2 failed, 4020 passed, 172 skipped in 149.65s (0:02:29) ============
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.16.3) 2.33.3`
 - nixpkgs: `/nix/store/00k5v1i44s1dqjryvq6q414rnha8x6ld-source`

### Notify maintainers

@GaetanLepage @natsukium @thomasjm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493624
