From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.fedora-messaging
Date: Mon, 09 Nov 2026 15:21:36 +0000
Message-ID: <585524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585524
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```
# latest master commit
nix --extra-experimental-features 'nix-command flakes' github:NixOS/nixpkgs?rev=df3d7b6c0343cac1071a137b75100da02b746ce7#python3Packages.fedora-messaging
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352501335

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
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
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/5hnjkhqlq8hn3vdjm6lqvbm91vm2gcmh-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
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
* Building wheel...
Successfully built fedora_messaging-3.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fedora_messaging-3.9.1-py3-none-any.whl
Traceback (most recent call last):
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/requirements.py", line 84, in __init__
    parsed = _parse_requirement(requirement_string)
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/_parser.py", line 107, in parse_requirement
    return _parse_requirement(Tokenizer(source, rules=DEFAULT_RULES))
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/_parser.py", line 125, in _parse_requirement
    url, specifier, marker = _parse_requirement_details(tokenizer)
                             ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/_parser.py", line 165, in _parse_requirement_details
    specifier = _parse_specifier(tokenizer)
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/_parser.py", line 256, in _parse_specifier
    with tokenizer.enclosing_tokens(
         ~~~~~~~~~~~~~~~~~~~~~~~~~~^
        "LEFT_PARENTHESIS",
        ^^^^^^^^^^^^^^^^^^^
        "RIGHT_PARENTHESIS",
        ^^^^^^^^^^^^^^^^^^^^
        around="version specifier",
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ):
    ^
  File "/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/contextlib.py", line 148, in __exit__
    next(self.gen)
    ~~~~^^^^^^^^^^
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/_tokenizer.py", line 195, in enclosing_tokens
    self.raise_syntax_error(
    ~~~~~~~~~~~~~~~~~~~~~~~^
        f"Expected matching {close_token} for {open_token}, after {around}",
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        span_start=open_position,
        ^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/_tokenizer.py", line 173, in raise_syntax_error
    raise ParserSyntaxError(
    ...<3 lines>...
    )
packaging._tokenizer.ParserSyntaxError: Expected matching RIGHT_PARENTHESIS for LEFT_PARENTHESIS, after version specifier
    jsonschema (>=3.2.0,<4.0.0 || >=4.0.0,<5.0.0)
               ~~~~~~~~~~~~~~~~^

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/metadata.py", line 746, in _process_requires_dist
    reqs.append(requirements.Requirement(req))
                ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/requirements.py", line 86, in __init__
    raise InvalidRequirement(str(e)) from e
packaging.requirements.InvalidRequirement: Expected matching RIGHT_PARENTHESIS for LEFT_PARENTHESIS, after version specifier
    jsonschema (>=3.2.0,<4.0.0 || >=4.0.0,<5.0.0)
               ~~~~~~~~~~~~~~~~^

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/70z0i1zdnhvbc8515rj5yx64n8xhbfin-python-runtime-deps-check-hook.py", line 97, in <module>
    requirements = metadata.requires_dist
                   ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/metadata.py", line 605, in __get__
    value = converter(value)
  File "/nix/store/6q8ri9gmzglxvqrjrr04iczi05q2c4vf-python3.14-packaging-26.3/lib/python3.14/site-packages/packaging/metadata.py", line 748, in _process_requires_dist
    raise self._invalid_metadata(
        f"{req!r} is invalid for {self.raw_name!r}", cause=exc
    ) from exc
packaging.metadata.InvalidMetadata: 'jsonschema (>=3.2.0,<4.0.0 || >=4.0.0,<5.0.0)' is invalid for 'requires-dist'
```
### Additional context

Responsible for the build failure of `weblate`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11pre1100280.3ec636362e18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/zqznszbq59yjk0cm3ray4pfyglaps6qb-source`

### Notify maintainers

@erictapen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585524
