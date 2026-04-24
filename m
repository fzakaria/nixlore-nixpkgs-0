From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.django-scheduler
Date: Fri, 24 Apr 2026 22:04:28 +0000
Message-ID: <513196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513196
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A python3Packages.django-scheduler`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327137527

### Relevant log output

```console
this derivation will be built:
  /nix/store/0p8c46wf0xfacx56sd369fhjc9skdp8m-python3.13-django-scheduler-1.0.drv
this path will be fetched (0.13 MiB download, 0.66 MiB unpacked):
  /nix/store/v31sy0viji9m2bgk622r97a0sh6r8idy-source
copying path '/nix/store/v31sy0viji9m2bgk622r97a0sh6r8idy-source' from 'https://cache.nixos.org'...
building '/nix/store/0p8c46wf0xfacx56sd369fhjc9skdp8m-python3.13-django-scheduler-1.0.drv'...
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/v31sy0viji9m2bgk622r97a0sh6r8idy-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/setup.py"
Running phase: patchPhase
applying patch /nix/store/c2fk2brwjarnrh0gg3vy8hq78b3zkm2w-index_together.patch
patching file schedule/models/calendars.py
Hunk #1 FAILED at 231.
1 out of 1 hunk FAILED -- saving rejects to file schedule/models/calendars.py.rej
patching file schedule/models/events.py
Hunk #1 FAILED at 92.
Hunk #2 FAILED at 571.
Hunk #3 FAILED at 594.
3 out of 3 hunks FAILED -- saving rejects to file schedule/models/events.py.rej
error: builder for '/nix/store/0p8c46wf0xfacx56sd369fhjc9skdp8m-python3.13-django-scheduler-1.0.drv' failed with exit code 1
```

### Additional context

Starter diff:
```
diff --git a/pkgs/development/python-modules/django-scheduler/default.nix b/pkgs/development/python-modules/django-scheduler/default.nix
index e87268bdf2d7..b9ae1d0f3346 100644
--- a/pkgs/development/python-modules/django-scheduler/default.nix
+++ b/pkgs/development/python-modules/django-scheduler/default.nix
@@ -9,6 +9,7 @@
   python-dateutil,
   pytz,
   setuptools,
+  vobject,
 }:
 
 buildPythonPackage rec {
@@ -30,6 +31,7 @@ buildPythonPackage rec {
     icalendar
     python-dateutil
     pytz
+    vobject
   ];
 
   nativeCheckInputs = [
@@ -41,18 +43,6 @@ buildPythonPackage rec {
     export DJANGO_SETTINGS_MODULE=tests.settings
   '';
 
-  patches = [
-    # Remove in Django 5.1
-    # https://github.com/llazzaro/django-scheduler/pull/567
-    ./index_together.patch
-  ];
-
-  postPatch = ''
-    # Remove in Django 5.1
-    substituteInPlace tests/settings.py \
-      --replace-fail "SHA1PasswordHasher" "PBKDF2PasswordHasher"
-  '';
-
   disabledTests = lib.optionals (lib.versionAtLeast django.version "5.1") [
     # test_delete_event_authenticated_user - AssertionError: 302 != 200
     "test_delete_event_authenticated_user"
```

### System metadata

-

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

@DerDennisOP


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513196
