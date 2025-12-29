From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.i686-embedded.OVMF
Date: Mon, 29 Dec 2025 05:23:45 +0000
Message-ID: <474967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474967
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Currently, the `newlib` dependency is broken for i686. There is, however, an open PR that fixes it https://github.com/NixOS/nixpkgs/pull/474725. If the patch of the PR patch is applied to nixpkgs, `newlib` is built succesfully, but OVMF still fails.

1. Fetch the `newlib` patch
```sh
wget https://github.com/NixOS/nixpkgs/pull/474725.patch
```
2. Apply to local nixpkgs
```sh
git am 474725.patch
```
3. Try building OVMF
```sh
nix build .#pkgsCross.i686-embedded.OVMF
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vga7br0a8w2px6qlyi6mkz1hpd0xsri2-edk2-202511-unvendored-src
source root is edk2-202511-unvendored-src
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
'BaseTools' -> '/nix/store/hgcvjb64npfj260220g8v0xi7ad1gl8l-edk2-202511/BaseTools'
applying patch /nix/store/0v86l5k8p5zrb55h23xq36m8hgwmbg7j-source/debian/patches/OvmfPkg-X64-add-opt-org.tianocore-UninstallMemAttrPr.patch
patching file OvmfPkg/Library/PlatformBootManagerLib/BdsPlatform.c
Hunk #1 succeeded at 1596 (offset -240 lines).
Hunk #2 succeeded at 1659 (offset -240 lines).
Hunk #3 succeeded at 1704 (offset -240 lines).
patching file OvmfPkg/Library/PlatformBootManagerLib/PlatformBootManagerLib.inf
Hunk #1 succeeded at 64 (offset 1 line).
Hunk #2 succeeded at 83 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./CryptoPkg/Library/OpensslLib/openssl/krb5/src/config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./MdeModulePkg/Universal/RegularExpressionDxe/oniguruma/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./SecurityPkg/DeviceSecurity/SpdmLib/libspdm/os_stub/openssllib/openssl/krb5/src/config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./CryptoPkg/Library/OpensslLib/openssl/krb5/src/config/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./MdeModulePkg/Universal/RegularExpressionDxe/oniguruma/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./SecurityPkg/DeviceSecurity/SpdmLib/libspdm/os_stub/openssllib/openssl/krb5/src/config/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
WORKSPACE: /build/edk2-202511-unvendored-src
EDK_TOOLS_PATH: /build/edk2-202511-unvendored-src/BaseTools
CONF_PATH: /build/edk2-202511-unvendored-src/Conf
Copying $EDK_TOOLS_PATH/Conf/build_rule.template
     to /build/edk2-202511-unvendored-src/Conf/build_rule.txt
Copying $EDK_TOOLS_PATH/Conf/tools_def.template
     to /build/edk2-202511-unvendored-src/Conf/tools_def.txt
Copying $EDK_TOOLS_PATH/Conf/target.template
     to /build/edk2-202511-unvendored-src/Conf/target.txt
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Build environment: Linux-6.18.1-zen1-x86_64-with-glibc2.40
Build start time: 00:00:00, Jan.01 1980

WORKSPACE        = /build/edk2-202511-unvendored-src
EDK_TOOLS_PATH   = /build/edk2-202511-unvendored-src/BaseTools
CONF_PATH        = /build/edk2-202511-unvendored-src/Conf
PYTHON_COMMAND   = python3


build.py...
 : error C0DE: Unknown fatal error when processing [/build/edk2-202511-unvendored-src/OvmfPkg/OvmfPkgIa32.dsc]
	
(Please send email to devel@edk2.groups.io for help, attaching following call stack trace!)

(Python 3.13.9 on linux) Traceback (most recent call last):
  File "/build/edk2-202511-unvendored-src/BaseTools/BinWrappers/PosixLike/../../Source/Python/build/build.py", line 2687, in Main
    MyBuild = Build(Target, Workspace, Option,LogQ)
  File "/build/edk2-202511-unvendored-src/BaseTools/BinWrappers/PosixLike/../../Source/Python/build/build.py", line 805, in __init__
    self.InitPreBuild()
    ~~~~~~~~~~~~~~~~~^^
  File "/build/edk2-202511-unvendored-src/BaseTools/BinWrappers/PosixLike/../../Source/Python/build/build.py", line 1005, in InitPreBuild
    self.LoadConfiguration()
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/edk2-202511-unvendored-src/BaseTools/BinWrappers/PosixLike/../../Source/Python/build/build.py", line 961, in LoadConfiguration
    self.GetToolChainAndFamilyFromDsc (self.PlatformFile)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/build/edk2-202511-unvendored-src/BaseTools/BinWrappers/PosixLike/../../Source/Python/build/build.py", line 895, in GetToolChainAndFamilyFromDsc
    dscobj = self.BuildDatabase[File, BuildArch]
             ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/build/edk2-202511-unvendored-src/BaseTools/Source/Python/Workspace/WorkspaceDatabase.py", line 104, in __getitem__
    BuildObject = self.CreateBuildObject(FilePath, Arch, Target, Toolchain)
  File "/build/edk2-202511-unvendored-src/BaseTools/Source/Python/Workspace/WorkspaceDatabase.py", line 120, in CreateBuildObject
    MetaFileStorage(self.WorkspaceDb, FilePath, FileType)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/edk2-202511-unvendored-src/BaseTools/Source/Python/Workspace/MetaFileTable.py", line 425, in __new__
    reval = Class._FILE_TABLE_[FileType](*Args)
  File "/build/edk2-202511-unvendored-src/BaseTools/Source/Python/Workspace/MetaFileTable.py", line 302, in __init__
    MetaFileTable.__init__(self, Cursor, MetaFile, MODEL_FILE_DSC, Temporary, FromItem)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/edk2-202511-unvendored-src/BaseTools/Source/Python/Workspace/MetaFileTable.py", line 38, in __init__
    MetaFile.TimeStamp,
    ^^^^^^^^^^^^^^^^^^
  File "/build/edk2-202511-unvendored-src/BaseTools/Source/Python/Common/Misc.py", line 1539, in TimeStamp
    return os.stat(self.Path)[8]
           ~~~~~~~^^^^^^^^^^^
  File "/build/edk2-202511-unvendored-src/BaseTools/Source/Python/Common/LongFilePathOs.py", line 51, in stat
    return os.stat(LongFilePath(path))
           ~~~~~~~^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/build/edk2-202511-unvendored-src/OvmfPkg/OvmfPkgIa32.dsc'


- Failed -
Build end time: 05:09:38, Dec.29 2025
Build total time: 00:00:00
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1-zen1, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers

@adamcstephens @RaitoBezarius @mjoerg @SigmaSquadron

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474967
