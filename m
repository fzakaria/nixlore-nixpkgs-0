From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.dulwich if Git has `withBreakingChanges = true`
Date: Fri, 16 Oct 2026 10:17:00 +0000
Message-ID: <574788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574788
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Check out Nixpkgs at 7fd4004d0511
- Build `python3Packages.dulwich` with overlays adding (a) `withBreakingChanges = true` to the definition of Git, (b) the parts of #573962 and #567405 that are necessary to avoid dependency eval failures but which haven't yet made it from `staging` to `master`:

    ```bash
    overlays=(
        'final: prev: { git = prev.git.override { withBreakingChanges = true; }; }'
        'final: prev: { gitMinimal = final.git.override { withManual = false; osxkeychainSupport = false; pythonSupport = false; perlSupport = false; withpcre2 = false; cargo = final.cargo.override { auditable = false; }; curl = if final.stdenv.hostPlatform.isFreeBSD then final.curlMinimal else final.curl; }; }'
        'final: prev: { pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [ (pyfinal: pyprev: { hatch-vcs = pyprev.hatch-vcs.overridePythonAttrs { doCheck = false; }; }) ]; }'
    )
    overlay_list='['
    for overlay in "${overlays[@]}"; do
        overlay_list="$overlay_list ($overlay)"
    done
    overlay_list="$overlay_list ]"
    nix-build -A python3Packages.dulwich --arg overlays "$overlay_list"
    ```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
=========================== short test summary info ============================
FAILED tests/compat/test_bundle_uri.py::BundleURICompatTestCase::test_bundle_from_git_fetch_with_bundle_client - AssertionError: git with args ['bundle', 'create', '/build/tmp.ONOEhgKxDa/t...
FAILED tests/compat/test_bundle_uri.py::BundleURICompatTestCase::test_incremental_bundle_with_prerequisites - AssertionError: git with args ['bundle', 'create', '/build/tmp.ONOEhgKxDa/t...
FAILED tests/compat/test_bundle_uri.py::BundleURIHTTPCompatTestCase::test_fetch_bundle_from_http - AssertionError: git with args ['bundle', 'create', '/build/tmp.ONOEhgKxDa/t...
FAILED tests/compat/test_bundle_uri.py::BundleURIHTTPCompatTestCase::test_fetch_bundle_list_from_http - AssertionError: git with args ['bundle', 'create', '/build/tmp.ONOEhgKxDa/t...
FAILED tests/compat/test_client.py::DulwichTCPClientTest::test_archive - AssertionError: git with args ['fast-import'] failed with 128: stdout=b'' s...
FAILED tests/compat/test_client.py::DulwichTCPClientTest::test_fetch_empty_pack - AssertionError: git with args ['fast-import'] failed with 128: stdout=b'' s...
FAILED tests/compat/test_client.py::DulwichTCPClientTest::test_fetch_pack - AssertionError: git with args ['fast-import'] failed with 128: stdout=b'' s...
FAILED tests/compat/test_client.py::DulwichTCPClientTest::test_fetch_pack_deepen_not - AssertionError: git with args ['fast-import'] failed with 128: stdout=b'' s...
FAILED tests/compat/test_client.py::DulwichTCPClientTest::test_fetch_pack_deepen_since - AssertionError: git with args ['fast-import'] failed with 128: stdout=b'' s...
...
```

### Additional context

Parent issue for tracking Git v3 breaking changes: #567918

95% sure this is an upstream problem, and upstream just can't cope with the changes to the repository formats and so forth that are coming with Git v3.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ghasbyyjrmlg6sl7v04hiq8n57kcy9a9-source`

### Notify maintainers

- python3Packages.dulwich maintainers: @k0ral, @sarahec
- Git maintainers: @wmertens, @kashw2, @me-and, @philiptaron, @zivarah

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574788
