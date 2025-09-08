From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ansible_2_17
Date: Mon, 08 Sep 2025 16:21:32 +0000
Message-ID: <441244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441244
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Step 1: Try to open a nix-shell/try to build a system configuration with package ansible_2_17 or ansible_2_16 (ansible works fine)

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/nkbfdij8lhgjg5kd8ap5s0vjgy15cxkv-python3.13-ansible-core-2.17.8.drv
building '/nix/store/nkbfdij8lhgjg5kd8ap5s0vjgy15cxkv-python3.13-ansible-core-2.17.8.drv'...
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
unpacking source archive /nix/store/hzcdidw0s2yin2659a26nlf58012nkmm-ansible_core-2.17.8.tar.gz
source root is ansible_core-2.17.8
setting SOURCE_DATE_EPOCH to timestamp 1738007128 of file "ansible_core-2.17.8/test/units/vars/test_variable_manager.py"
Running phase: patchPhase
patching script interpreter paths in packaging/cli-doc/build.py
packaging/cli-doc/build.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python"
setuptools replace: "setuptools >= 66.1.0, <= 75.8.0"
substituteStream() in derivation python3.13-ansible-core-2.17.8: ERROR: pattern wheel\ ==\ 0.45.1 doesn't match anything in file 'pyproject.toml'
error: builder for '/nix/store/nkbfdij8lhgjg5kd8ap5s0vjgy15cxkv-python3.13-ansible-core-2.17.8.drv' failed with exit code 1;
       last 22 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/hzcdidw0s2yin2659a26nlf58012nkmm-ansible_core-2.17.8.tar.gz
       > source root is ansible_core-2.17.8
       > setting SOURCE_DATE_EPOCH to timestamp 1738007128 of file "ansible_core-2.17.8/test/units/vars/test_variable_manager.py"
       > Running phase: patchPhase
       > patching script interpreter paths in packaging/cli-doc/build.py
       > packaging/cli-doc/build.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python"
       > setuptools replace: "setuptools >= 66.1.0, <= 75.8.0"
       > substituteStream() in derivation python3.13-ansible-core-2.17.8: ERROR: pattern wheel\ ==\ 0.45.1 doesn't match anything in file 'pyproject.toml'
       For full logs, run:
         nix log /nix/store/nkbfdij8lhgjg5kd8ap5s0vjgy15cxkv-python3.13-ansible-core-2.17.8.drv
```
### Additional context

This is my first issue on nixpkgs.

When looking for the hydra build I get the following error:

500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%ansible_2_17%', 2='10'] at /nix/store/r19x4yy74x5y9pjvj9l92pc13mrqx1al-hydra-0.1.20250814.0d2a030/libexec/hydra/lib/Hydra/Controller/Root.pm line 538

Cheers!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`

### Notify maintainers

@HarisDotParis @robsliwi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441244
