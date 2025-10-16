From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ratarmountcore
Date: Thu, 16 Oct 2025 23:19:21 +0000
Message-ID: <452758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452758
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```bash
❯ nix run nixpkgs#ratarmount -- --version
error: Cannot build '/nix/store/v6sb8nxyqzfcn5d0zr57grk9msmcd3p8-python3.13-ratarmountcore-1.1.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0mwiclq6c5x7dz87yarqxi7mpx9ay74f-python3.13-ratarmountcore-1.1.2
         /nix/store/jhx979wdqw1hg55vw1jrqacqagbmax40-python3.13-ratarmountcore-1.1.2-dist
       Last 25 log lines:
       >             # file inside ~/.cache/ratarmount.
       >             if not isinstance(openedURL, str) and 'tarFileName' not in options:
       >                 options['tarFileName'] = fileOrPath
       >
       >             fileOrPath = openedURL
       >
       >         autoPrioritizedBackends: List[str] = []
       >         joinedFileName = ''
       >         if isinstance(fileOrPath, (str, os.PathLike)):
       >             path = Path(fileOrPath)
       >             if not path.exists():
       > >               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
       > E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmpmajavd74/triple-compressed-nested-tar.tgz.tgz.gz
       >
       > ratarmountcore/mountsource/factory.py:297: RatarmountError
       > 0 assertions tested.
       > =========================== short test summary info ============================
       > FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[0-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
       > FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[1-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
       > FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[2-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
       > FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[3-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
       > FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[4-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
       > FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[5-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
       > FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[6-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
       > ===== 7 failed, 166 passed, 2 skipped, 15 deselected in 228.65s (0:03:48) ======
       For full logs, run:
         nix log /nix/store/v6sb8nxyqzfcn5d0zr57grk9msmcd3p8-python3.13-ratarmountcore-1.1.2.drv
error: Cannot build '/nix/store/ws1fnssrkgvafiwq2qf9pm4idy6nwm26-python3.13-ratarmount-1.1.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8y62lgwf5sr59k1v5q7f596nmjic1l94-python3.13-ratarmount-1.1.2-dist
         /nix/store/a2rvc872xmmsficfih7mm11c8r0axxbz-python3.13-ratarmount-1.1.2
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308912662

### Relevant log output

```console
pytest flags: -m pytest --ignore-glob=tests/test_BlockParallelReaders.py -k not\ \(test_file_versions\)\ and\ not\ \(test_stream_compressed\)\ and\ not\ \(test_chimera_file\)\ and\ not\ \(test_URLContextManager\)\ and\ not\ \(test_URL\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source/core
configfile: pyproject.toml
collected 190 items / 15 deselected / 175 selected                             

tests/test_AutoMountLayer.py ...FFFFFFF                                  [  5%]
tests/test_EXT4MountSource.py ..                                         [  6%]
tests/test_LibarchiveMountSource.py ............                         [ 13%]
tests/test_Py7zrMountSource.py .                                         [ 14%]
tests/test_RarMountSource.py .                                           [ 14%]
tests/test_SQLARMountSource.py .........                                 [ 20%]
tests/test_SQLiteBlobFile.py ..                                          [ 21%]
tests/test_SQLiteIndex.py ..                                             [ 22%]
tests/test_SQLiteIndexMountSource.py .                                   [ 22%]
tests/test_SQLiteIndexedTar.py ......................................... [ 46%]
...............................                                          [ 64%]
tests/test_SQLiteIndexedTarFsspec.py ..                                  [ 65%]
tests/test_SingleFileMountSource.py .....                                [ 68%]
tests/test_SquashfsMountSource.py .ss                                    [ 69%]
tests/test_StenciledFile.py .......................                      [ 82%]
tests/test_SubvolumesMountSource.py ....                                 [ 85%]
tests/test_UnionMountSource.py .....                                     [ 88%]
tests/test_ZipMountSource.py ..                                          [ 89%]
tests/test_compressions.py ....                                          [ 91%]
tests/test_factory.py ......                                             [ 94%]
tests/test_formats.py .                                                  [ 95%]
tests/test_utils.py ........                                             [100%]

=================================== FAILURES ===================================
______________ TestAutoMountLayer.test_recursion_depth[0-False-1] ______________

parallelization = 1, recursive = False, maxRecursionDepth = 0

    @staticmethod
    @pytest.mark.parametrize("recursive", [False])
    @pytest.mark.parametrize("maxRecursionDepth", range(7))
    def test_recursion_depth(parallelization, recursive, maxRecursionDepth):
        name = "triple-compressed-nested-tar"
        archivePath = f"tests/{name}.tgz.tgz.gz"
        options = {
            'clearIndexCache': True,
            'recursive': recursive,
            'recursionDepth': maxRecursionDepth,
            'parallelization': parallelization,
        }
>       with copy_test_file(archivePath) as path, open_mount_source(path, **options) as mountSource:
                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_AutoMountLayer.py:155: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

fileOrPath = '/build/tmpbbesot5c/triple-compressed-nested-tar.tgz.tgz.gz'
options = {'clearIndexCache': True, 'parallelization': 1, 'recursionDepth': 0, 'recursive': False}
printDebug = 0, autoPrioritizedBackends = [], joinedFileName = ''
path = PosixPath('/build/tmpbbesot5c/triple-compressed-nested-tar.tgz.tgz.gz')

    def open_mount_source(fileOrPath: Union[str, IO[bytes], os.PathLike], **options) -> MountSource:
        printDebug = int(options.get("printDebug", 0)) if isinstance(options.get("printDebug", 0), int) else 0
    
        if isinstance(fileOrPath, str) and '://' in fileOrPath:
            openedURL = try_open_url(fileOrPath, printDebug=printDebug)
    
            # If the URL pointed to a folder, return a MountSource, else open the returned file object as an archive.
            if isinstance(openedURL, MountSource):
                return openedURL
    
            # Add tarFileName argument so that mounting a TAR file via SSH can create a properly named index
            # file inside ~/.cache/ratarmount.
            if not isinstance(openedURL, str) and 'tarFileName' not in options:
                options['tarFileName'] = fileOrPath
    
            fileOrPath = openedURL
    
        autoPrioritizedBackends: List[str] = []
        joinedFileName = ''
        if isinstance(fileOrPath, (str, os.PathLike)):
            path = Path(fileOrPath)
            if not path.exists():
>               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmpbbesot5c/triple-compressed-nested-tar.tgz.tgz.gz

ratarmountcore/mountsource/factory.py:297: RatarmountError
______________ TestAutoMountLayer.test_recursion_depth[1-False-1] ______________

parallelization = 1, recursive = False, maxRecursionDepth = 1

    @staticmethod
    @pytest.mark.parametrize("recursive", [False])
    @pytest.mark.parametrize("maxRecursionDepth", range(7))
    def test_recursion_depth(parallelization, recursive, maxRecursionDepth):
        name = "triple-compressed-nested-tar"
        archivePath = f"tests/{name}.tgz.tgz.gz"
        options = {
            'clearIndexCache': True,
            'recursive': recursive,
            'recursionDepth': maxRecursionDepth,
            'parallelization': parallelization,
        }
>       with copy_test_file(archivePath) as path, open_mount_source(path, **options) as mountSource:
                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_AutoMountLayer.py:155: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

fileOrPath = '/build/tmp8x06trao/triple-compressed-nested-tar.tgz.tgz.gz'
options = {'clearIndexCache': True, 'parallelization': 1, 'recursionDepth': 1, 'recursive': False}
printDebug = 0, autoPrioritizedBackends = [], joinedFileName = ''
path = PosixPath('/build/tmp8x06trao/triple-compressed-nested-tar.tgz.tgz.gz')

    def open_mount_source(fileOrPath: Union[str, IO[bytes], os.PathLike], **options) -> MountSource:
        printDebug = int(options.get("printDebug", 0)) if isinstance(options.get("printDebug", 0), int) else 0
    
        if isinstance(fileOrPath, str) and '://' in fileOrPath:
            openedURL = try_open_url(fileOrPath, printDebug=printDebug)
    
            # If the URL pointed to a folder, return a MountSource, else open the returned file object as an archive.
            if isinstance(openedURL, MountSource):
                return openedURL
    
            # Add tarFileName argument so that mounting a TAR file via SSH can create a properly named index
            # file inside ~/.cache/ratarmount.
            if not isinstance(openedURL, str) and 'tarFileName' not in options:
                options['tarFileName'] = fileOrPath
    
            fileOrPath = openedURL
    
        autoPrioritizedBackends: List[str] = []
        joinedFileName = ''
        if isinstance(fileOrPath, (str, os.PathLike)):
            path = Path(fileOrPath)
            if not path.exists():
>               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmp8x06trao/triple-compressed-nested-tar.tgz.tgz.gz

ratarmountcore/mountsource/factory.py:297: RatarmountError
______________ TestAutoMountLayer.test_recursion_depth[2-False-1] ______________

parallelization = 1, recursive = False, maxRecursionDepth = 2

    @staticmethod
    @pytest.mark.parametrize("recursive", [False])
    @pytest.mark.parametrize("maxRecursionDepth", range(7))
    def test_recursion_depth(parallelization, recursive, maxRecursionDepth):
        name = "triple-compressed-nested-tar"
        archivePath = f"tests/{name}.tgz.tgz.gz"
        options = {
            'clearIndexCache': True,
            'recursive': recursive,
            'recursionDepth': maxRecursionDepth,
            'parallelization': parallelization,
        }
>       with copy_test_file(archivePath) as path, open_mount_source(path, **options) as mountSource:
                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_AutoMountLayer.py:155: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

fileOrPath = '/build/tmprh3gro55/triple-compressed-nested-tar.tgz.tgz.gz'
options = {'clearIndexCache': True, 'parallelization': 1, 'recursionDepth': 2, 'recursive': False}
printDebug = 0, autoPrioritizedBackends = [], joinedFileName = ''
path = PosixPath('/build/tmprh3gro55/triple-compressed-nested-tar.tgz.tgz.gz')

    def open_mount_source(fileOrPath: Union[str, IO[bytes], os.PathLike], **options) -> MountSource:
        printDebug = int(options.get("printDebug", 0)) if isinstance(options.get("printDebug", 0), int) else 0
    
        if isinstance(fileOrPath, str) and '://' in fileOrPath:
            openedURL = try_open_url(fileOrPath, printDebug=printDebug)
    
            # If the URL pointed to a folder, return a MountSource, else open the returned file object as an archive.
            if isinstance(openedURL, MountSource):
                return openedURL
    
            # Add tarFileName argument so that mounting a TAR file via SSH can create a properly named index
            # file inside ~/.cache/ratarmount.
            if not isinstance(openedURL, str) and 'tarFileName' not in options:
                options['tarFileName'] = fileOrPath
    
            fileOrPath = openedURL
    
        autoPrioritizedBackends: List[str] = []
        joinedFileName = ''
        if isinstance(fileOrPath, (str, os.PathLike)):
            path = Path(fileOrPath)
            if not path.exists():
>               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmprh3gro55/triple-compressed-nested-tar.tgz.tgz.gz

ratarmountcore/mountsource/factory.py:297: RatarmountError
______________ TestAutoMountLayer.test_recursion_depth[3-False-1] ______________

parallelization = 1, recursive = False, maxRecursionDepth = 3

    @staticmethod
    @pytest.mark.parametrize("recursive", [False])
    @pytest.mark.parametrize("maxRecursionDepth", range(7))
    def test_recursion_depth(parallelization, recursive, maxRecursionDepth):
        name = "triple-compressed-nested-tar"
        archivePath = f"tests/{name}.tgz.tgz.gz"
        options = {
            'clearIndexCache': True,
            'recursive': recursive,
            'recursionDepth': maxRecursionDepth,
            'parallelization': parallelization,
        }
>       with copy_test_file(archivePath) as path, open_mount_source(path, **options) as mountSource:
                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_AutoMountLayer.py:155: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

fileOrPath = '/build/tmp0dnqvhy4/triple-compressed-nested-tar.tgz.tgz.gz'
options = {'clearIndexCache': True, 'parallelization': 1, 'recursionDepth': 3, 'recursive': False}
printDebug = 0, autoPrioritizedBackends = [], joinedFileName = ''
path = PosixPath('/build/tmp0dnqvhy4/triple-compressed-nested-tar.tgz.tgz.gz')

    def open_mount_source(fileOrPath: Union[str, IO[bytes], os.PathLike], **options) -> MountSource:
        printDebug = int(options.get("printDebug", 0)) if isinstance(options.get("printDebug", 0), int) else 0
    
        if isinstance(fileOrPath, str) and '://' in fileOrPath:
            openedURL = try_open_url(fileOrPath, printDebug=printDebug)
    
            # If the URL pointed to a folder, return a MountSource, else open the returned file object as an archive.
            if isinstance(openedURL, MountSource):
                return openedURL
    
            # Add tarFileName argument so that mounting a TAR file via SSH can create a properly named index
            # file inside ~/.cache/ratarmount.
            if not isinstance(openedURL, str) and 'tarFileName' not in options:
                options['tarFileName'] = fileOrPath
    
            fileOrPath = openedURL
    
        autoPrioritizedBackends: List[str] = []
        joinedFileName = ''
        if isinstance(fileOrPath, (str, os.PathLike)):
            path = Path(fileOrPath)
            if not path.exists():
>               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmp0dnqvhy4/triple-compressed-nested-tar.tgz.tgz.gz

ratarmountcore/mountsource/factory.py:297: RatarmountError
______________ TestAutoMountLayer.test_recursion_depth[4-False-1] ______________

parallelization = 1, recursive = False, maxRecursionDepth = 4

    @staticmethod
    @pytest.mark.parametrize("recursive", [False])
    @pytest.mark.parametrize("maxRecursionDepth", range(7))
    def test_recursion_depth(parallelization, recursive, maxRecursionDepth):
        name = "triple-compressed-nested-tar"
        archivePath = f"tests/{name}.tgz.tgz.gz"
        options = {
            'clearIndexCache': True,
            'recursive': recursive,
            'recursionDepth': maxRecursionDepth,
            'parallelization': parallelization,
        }
>       with copy_test_file(archivePath) as path, open_mount_source(path, **options) as mountSource:
                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_AutoMountLayer.py:155: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

fileOrPath = '/build/tmp069pf6tq/triple-compressed-nested-tar.tgz.tgz.gz'
options = {'clearIndexCache': True, 'parallelization': 1, 'recursionDepth': 4, 'recursive': False}
printDebug = 0, autoPrioritizedBackends = [], joinedFileName = ''
path = PosixPath('/build/tmp069pf6tq/triple-compressed-nested-tar.tgz.tgz.gz')

    def open_mount_source(fileOrPath: Union[str, IO[bytes], os.PathLike], **options) -> MountSource:
        printDebug = int(options.get("printDebug", 0)) if isinstance(options.get("printDebug", 0), int) else 0
    
        if isinstance(fileOrPath, str) and '://' in fileOrPath:
            openedURL = try_open_url(fileOrPath, printDebug=printDebug)
    
            # If the URL pointed to a folder, return a MountSource, else open the returned file object as an archive.
            if isinstance(openedURL, MountSource):
                return openedURL
    
            # Add tarFileName argument so that mounting a TAR file via SSH can create a properly named index
            # file inside ~/.cache/ratarmount.
            if not isinstance(openedURL, str) and 'tarFileName' not in options:
                options['tarFileName'] = fileOrPath
    
            fileOrPath = openedURL
    
        autoPrioritizedBackends: List[str] = []
        joinedFileName = ''
        if isinstance(fileOrPath, (str, os.PathLike)):
            path = Path(fileOrPath)
            if not path.exists():
>               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmp069pf6tq/triple-compressed-nested-tar.tgz.tgz.gz

ratarmountcore/mountsource/factory.py:297: RatarmountError
______________ TestAutoMountLayer.test_recursion_depth[5-False-1] ______________

parallelization = 1, recursive = False, maxRecursionDepth = 5

    @staticmethod
    @pytest.mark.parametrize("recursive", [False])
    @pytest.mark.parametrize("maxRecursionDepth", range(7))
    def test_recursion_depth(parallelization, recursive, maxRecursionDepth):
        name = "triple-compressed-nested-tar"
        archivePath = f"tests/{name}.tgz.tgz.gz"
        options = {
            'clearIndexCache': True,
            'recursive': recursive,
            'recursionDepth': maxRecursionDepth,
            'parallelization': parallelization,
        }
>       with copy_test_file(archivePath) as path, open_mount_source(path, **options) as mountSource:
                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_AutoMountLayer.py:155: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

fileOrPath = '/build/tmpcv_t5_2n/triple-compressed-nested-tar.tgz.tgz.gz'
options = {'clearIndexCache': True, 'parallelization': 1, 'recursionDepth': 5, 'recursive': False}
printDebug = 0, autoPrioritizedBackends = [], joinedFileName = ''
path = PosixPath('/build/tmpcv_t5_2n/triple-compressed-nested-tar.tgz.tgz.gz')

    def open_mount_source(fileOrPath: Union[str, IO[bytes], os.PathLike], **options) -> MountSource:
        printDebug = int(options.get("printDebug", 0)) if isinstance(options.get("printDebug", 0), int) else 0
    
        if isinstance(fileOrPath, str) and '://' in fileOrPath:
            openedURL = try_open_url(fileOrPath, printDebug=printDebug)
    
            # If the URL pointed to a folder, return a MountSource, else open the returned file object as an archive.
            if isinstance(openedURL, MountSource):
                return openedURL
    
            # Add tarFileName argument so that mounting a TAR file via SSH can create a properly named index
            # file inside ~/.cache/ratarmount.
            if not isinstance(openedURL, str) and 'tarFileName' not in options:
                options['tarFileName'] = fileOrPath
    
            fileOrPath = openedURL
    
        autoPrioritizedBackends: List[str] = []
        joinedFileName = ''
        if isinstance(fileOrPath, (str, os.PathLike)):
            path = Path(fileOrPath)
            if not path.exists():
>               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmpcv_t5_2n/triple-compressed-nested-tar.tgz.tgz.gz

ratarmountcore/mountsource/factory.py:297: RatarmountError
______________ TestAutoMountLayer.test_recursion_depth[6-False-1] ______________

parallelization = 1, recursive = False, maxRecursionDepth = 6

    @staticmethod
    @pytest.mark.parametrize("recursive", [False])
    @pytest.mark.parametrize("maxRecursionDepth", range(7))
    def test_recursion_depth(parallelization, recursive, maxRecursionDepth):
        name = "triple-compressed-nested-tar"
        archivePath = f"tests/{name}.tgz.tgz.gz"
        options = {
            'clearIndexCache': True,
            'recursive': recursive,
            'recursionDepth': maxRecursionDepth,
            'parallelization': parallelization,
        }
>       with copy_test_file(archivePath) as path, open_mount_source(path, **options) as mountSource:
                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_AutoMountLayer.py:155: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

fileOrPath = '/build/tmp_0lbigul/triple-compressed-nested-tar.tgz.tgz.gz'
options = {'clearIndexCache': True, 'parallelization': 1, 'recursionDepth': 6, 'recursive': False}
printDebug = 0, autoPrioritizedBackends = [], joinedFileName = ''
path = PosixPath('/build/tmp_0lbigul/triple-compressed-nested-tar.tgz.tgz.gz')

    def open_mount_source(fileOrPath: Union[str, IO[bytes], os.PathLike], **options) -> MountSource:
        printDebug = int(options.get("printDebug", 0)) if isinstance(options.get("printDebug", 0), int) else 0
    
        if isinstance(fileOrPath, str) and '://' in fileOrPath:
            openedURL = try_open_url(fileOrPath, printDebug=printDebug)
    
            # If the URL pointed to a folder, return a MountSource, else open the returned file object as an archive.
            if isinstance(openedURL, MountSource):
                return openedURL
    
            # Add tarFileName argument so that mounting a TAR file via SSH can create a properly named index
            # file inside ~/.cache/ratarmount.
            if not isinstance(openedURL, str) and 'tarFileName' not in options:
                options['tarFileName'] = fileOrPath
    
            fileOrPath = openedURL
    
        autoPrioritizedBackends: List[str] = []
        joinedFileName = ''
        if isinstance(fileOrPath, (str, os.PathLike)):
            path = Path(fileOrPath)
            if not path.exists():
>               raise RatarmountError(f"Mount source does not exist: {fileOrPath!s}")
E               ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/tmp_0lbigul/triple-compressed-nested-tar.tgz.tgz.gz

ratarmountcore/mountsource/factory.py:297: RatarmountError
0 assertions tested.
=========================== short test summary info ============================
FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[0-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[1-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[2-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[3-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[4-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[5-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
FAILED tests/test_AutoMountLayer.py::TestAutoMountLayer::test_recursion_depth[6-False-1] - ratarmountcore.utils.RatarmountError: Mount source does not exist: /build/t...
===== 7 failed, 166 passed, 2 skipped, 15 deselected in 192.86s (0:03:12) ======
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20251012.cf3f5c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - nixpkgs: `/nix/store/la80d03vcf555bkcjp84cij5c4i63m5n-source`

### Notify maintainers

@mxmlnkn 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452758
