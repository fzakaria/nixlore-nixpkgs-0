From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.django-anymail
Date: Wed, 25 Feb 2026 05:09:48 +0000
Message-ID: <493914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493914
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```bash
nix build -L --show-trace github:nixos/nixpkgs/nixos-unstable#legacyPackages.x86_64-linux.python3Packages.django-anymail
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322179423/nixlog/2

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
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/3lz0lliw6l389kmyn2cw2x0lwhj0n3nv-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built django_anymail-14.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for django_anymail-14.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed django_anymail-14.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/fqj0xiqa9s1s1k0zgbnsyvlf047gcj2j-python3.13-django-anymail-14.0
checking for references to /build/ in /nix/store/fqj0xiqa9s1s1k0zgbnsyvlf047gcj2j-python3.13-django-anymail-14.0...
patching script interpreter paths in /nix/store/fqj0xiqa9s1s1k0zgbnsyvlf047gcj2j-python3.13-django-anymail-14.0
stripping (with command strip and flags -S -p) in  /nix/store/fqj0xiqa9s1s1k0zgbnsyvlf047gcj2j-python3.13-django-anymail-14.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/qb784xmcmxg9vlbk3nc1nxbb7x966rli-python3.13-django-anymail-14.0-dist
checking for references to /build/ in /nix/store/qb784xmcmxg9vlbk3nc1nxbb7x966rli-python3.13-django-anymail-14.0-dist...
patching script interpreter paths in /nix/store/qb784xmcmxg9vlbk3nc1nxbb7x966rli-python3.13-django-anymail-14.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Excluding tests tagged: ['live']
Using settings module 'tests.test_settings.settings_5_0'.
Found 1157 test(s).
System check identified no issues (0 silenced).
..............................................................................................................................................................................s.......................................................................................................................................................................................................................................................................................................................................................................................................................................................................sssssssssss........................................................................................................E.........................s.s.s.....s.....................................................................................................................ssssssssssssss....................................................................................................................................................................................................................................................
======================================================================
ERROR: test_attachments (tests.test_resend_backend.ResendBackendStandardEmailTests.test_attachments)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_resend_backend.py", line 218, in test_attachments
    self.message.send()
    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/b66jri3wrpliphng1pn7l36bd45y4wl1-python3.13-django-5.2.11/lib/python3.13/site-packages/django/core/mail/message.py", line 307, in send
    return self.get_connection(fail_silently).send_messages([self])
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/build/source/anymail/backends/base.py", line 141, in send_messages
    sent = self._send(message)
  File "/build/source/anymail/backends/base_requests.py", line 51, in _send
    return super()._send(message)
           ~~~~~~~~~~~~~^^^^^^^^^
  File "/build/source/anymail/backends/base.py", line 170, in _send
    payload = self.build_message_payload(message, self.send_defaults)
  File "/build/source/anymail/backends/resend.py", line 46, in build_message_payload
    return ResendPayload(message, defaults, self)
  File "/build/source/anymail/backends/resend.py", line 95, in __init__
    super().__init__(message, defaults, backend, headers=headers, *args, **kwargs)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/anymail/backends/base_requests.py", line 200, in __init__
    super().__init__(message, defaults, backend)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/anymail/backends/base.py", line 373, in __init__
    setter(value)
    ~~~~~~^^^^^^^
  File "/build/source/anymail/backends/resend.py", line 222, in set_attachments
    self.make_attachment(attachment) for attachment in attachments
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File "/build/source/anymail/backends/resend.py", line 196, in make_attachment
    self.unsupported_feature(
    ~~~~~~~~~~~~~~~~~~~~~~~~^
        f"attachments of type {attachment.mimetype} with name {filename!r}"
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/build/source/anymail/backends/base.py", line 393, in unsupported_feature
    raise AnymailUnsupportedFeature(
    ...<4 lines>...
    )
anymail.exceptions.AnymailUnsupportedFeature: Resend does not support attachments of type image/x-emoticon with name 'émoticône.img'

----------------------------------------------------------------------
Ran 1157 tests in 4.846s

FAILED (errors=1, skipped=30)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260202.4747257`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1+1`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/store/ngdfag0pfs1h54pbjs9ywah4zhqsphf1-source`

### Notify maintainers

@onny (maintainer) @mweinelt (latest update)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493914
