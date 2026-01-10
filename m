From: "thomas-maurice" <thomas-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt: libvirt.libvirtError: internal error: Unable to initialize libxml2 schema types
Date: Sat, 10 Jan 2026 21:39:33 +0000
Message-ID: <478831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478831
X-GitHub-Login: thomas-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Libvirt doesn't build on OSX Tahoe

### Steps to reproduce

Just install libvirt

### Expected behaviour

It installs

### Screenshots

N/A

### Relevant log output
```console
Last loglines of nix log /nix/store/wbhqkmq8cvmz7cgcz4mw8h1lnh544rbi-python3.13-libvirt-11.7.0.drv


Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for libvirt_python-11.7.0-cp313-cp313-macosx_14_0_arm64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed libvirt_python-11.7.0-cp313-cp313-macosx_14_0_arm64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-32768-327248880/ in /nix/store/p4h81kqgz4waw3kxnbdqfwzdmiys76sg-python3.13-libvirt-11.7.0...
patching script interpreter paths in /nix/store/p4h81kqgz4waw3kxnbdqfwzdmiys76sg-python3.13-libvirt-11.7.0
stripping (with command strip and flags -S) in  /nix/store/p4h81kqgz4waw3kxnbdqfwzdmiys76sg-python3.13-libvirt-11.7.0/lib
checking for references to /nix/var/nix/builds/nix-32768-327248880/ in /nix/store/gx12x3drypi5hw279s3yfgl5lwn44q94-python3.13-libvirt-11.7.0-dist...
patching script interpreter paths in /nix/store/gx12x3drypi5hw279s3yfgl5lwn44q94-python3.13-libvirt-11.7.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: libvirt
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-32768-327248880/source
configfile: pyproject.toml
collected 19 items

tests/test_aio.py s.s..                                                  [ 26%]
tests/test_api_coverage.py s                                             [ 31%]
tests/test_conn.py ....                                                  [ 52%]
tests/test_domain.py ..                                                  [ 63%]
tests/test_domain_checkpoint.py F                                        [ 68%]
tests/test_domain_snapshot.py .                                          [ 73%]
tests/test_interface.py .                                                [ 78%]
tests/test_network.py .                                                  [ 84%]
tests/test_nodedev.py .                                                  [ 89%]
tests/test_storage.py ..                                                 [100%]

=================================== FAILURES ===================================
_______________ TestLibvirtDomainCheckpoint.testCheckpointCreate _______________

self = <test_domain_checkpoint.TestLibvirtDomainCheckpoint testMethod=testCheckpointCreate>

    @unittest.skipUnless(hasattr(libvirt.virDomain, "checkpointCreateXML"),
                         "checkpoints not supported in this libvirt")
    def testCheckpointCreate(self):
>       cp = self.dom.checkpointCreateXML("<domaincheckpoint/>")
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_domain_checkpoint.py:17:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <libvirt.virDomain object at 0x108c90590>
xmlDesc = '<domaincheckpoint/>', flags = 0

    def checkpointCreateXML(self, xmlDesc, flags=0):
        """Create a new checkpoint using @xmlDesc, with a top-level
        <domaincheckpoint> element, on a running @domain.  Note that
        @xmlDesc must validate against the <domaincheckpoint> XML schema.
        Typically, it is more common to create a new checkpoint as part of
        kicking off a backup job with virDomainBackupBegin(); however, it
        is also possible to start a checkpoint without a backup.

        See https://libvirt.org/formatcheckpoint.html#checkpoint-xml
        for more details on @xmlDesc. In particular, some hypervisors may require
        particular disk formats, such as qcow2, in order to support this
        command; where @xmlDesc can be used to limit the checkpoint to a working
        subset of the domain's disks.

        If @flags includes VIR_DOMAIN_CHECKPOINT_CREATE_REDEFINE, then this
        is a request to reinstate checkpoint metadata that was previously
        captured from virDomainCheckpointGetXMLDesc() before removing that
        metadata, rather than creating a new checkpoint.  Note that while
        original creation can omit a number of elements from @xmlDesc (and
        libvirt will supply sane defaults based on the domain state at that
        point in time), a redefinition must supply more elements (as the
        domain may have changed in the meantime, so that libvirt no longer
        has a way to resupply correct defaults).  Not all hypervisors support
        this flag.

        If @flags includes VIR_DOMAIN_CHECKPOINT_CREATE_REDEFINE_VALIDATE along with
        VIR_DOMAIN_CHECKPOINT_CREATE_REDEFINE the state of the metadata related
        to the disk state of the redefined checkpoint is validated. Note that
        hypervisors may require that the @domain is running to perform validation.

        If @flags includes VIR_DOMAIN_CHECKPOINT_CREATE_QUIESCE, then the
        libvirt will attempt to use guest agent to freeze and thaw all file
        systems in use within domain OS. However, if the guest agent is not
        present, an error is thrown. This flag is incompatible with
        VIR_DOMAIN_CHECKPOINT_CREATE_REDEFINE.

        Note: A checkpoint represents point in time after which blocks changed by
        the hypervisor are tracked. The tracking of changed blocks notes only whether
        a block was modified, but does not preserve the old contents.
        The main purpose of checkpoints is to enable incremental backups. But for a
        checkpoint to be useful for this purpose, a backup must be performed at the
        same time as the checkpoint is created.
        This is done via the virDomainBackupBegin API, which also allows to create a
        checkpoint at the same time. Creating checkpoints with
        virDomainCheckpointCreateXML is generally only useful for re-creating the
        libvirt metadata. """
        ret = libvirtmod.virDomainCheckpointCreateXML(self._o, xmlDesc, flags)
        if ret is None:
>           raise libvirtError('virDomainCheckpointCreateXML() failed')
E           libvirt.libvirtError: internal error: Unable to initialize libxml2 schema types

/nix/store/p4h81kqgz4waw3kxnbdqfwzdmiys76sg-python3.13-libvirt-11.7.0/lib/python3.13/site-packages/libvirt.py:1306: libvirtError
=========================== short test summary info ============================
FAILED tests/test_domain_checkpoint.py::TestLibvirtDomainCheckpoint::testCheckpointCreate - libvirt.libvirtError: internal error: Unable to initialize libxml2 schema t...
=================== 1 failed, 15 passed, 3 skipped in 0.18s ====================
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/r4wimwfnbc5vw0zifxyzxicz03k6rkiz-nixpkgs/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478831
