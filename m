From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.clustershell
Date: Fri, 06 Nov 2026 20:51:43 +0000
Message-ID: <584151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584151
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- `nix-build -A python3Pakcages.clustershell`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350247356/log

### Relevant log output
```console
unpacking source archive /nix/store/wxm1gl54rhgsw24zch86kwj5pb3fkd6g-clustershell-1.10.1.tar.gz
source root is clustershell-1.10.1
setting SOURCE_DATE_EPOCH to timestamp 1784239609 of file "clustershell-1.10.1/setup.cfg"
Running phase: patchPhase
substitute(): ERROR: file 'tests/bin' does not exist


can be fixed easily with the following:


for f in $(find tests -maxdepth 1 -type f); do


But then there are still a bunch of tests failure to fix:

unittest flags: discover tests -p \*Test.py
E.sssssssssE.......E....E.Increase RLIMIT_NOFILE?
.E...........E............................................................................................................................................................................................................................<ClusterShell.Worker.Worker.StreamClient instance at 0x7ffff68c7350 key <ClusterShell.Worker.Worker.StreamWorker object at 0x7ffff68c7460>>: [Errno 32] Broken pipe
...<ClusterShell.Worker.Worker.StreamClient instance at 0x7ffff6b5c500 key <ClusterShell.Worker.Worker.StreamWorker object at 0x7ffff6b5caa0>>: [Errno 32] Broken pipe
........<ClusterShell.Worker.Worker.StreamClient instance at 0x7ffff6c3ccb0 key <ClusterShell.Worker.Worker.StreamWorker object at 0x7ffff5f97d10>>: [Errno 32] Broken pipe
...<ClusterShell.Worker.Worker.StreamClient instance at 0x7ffff6c3c890 key <ClusterShell.Worker.Worker.StreamWorker object at 0x7ffff5f97ad0>>: [Errno 32] Broken pipe
.....................E............./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
Exception in thread <Thread(Task-42, started 140737306949312)>:
Traceback (most recent call last):
  File "/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Task.py", line 389, in _thread_start
    self._resume()
    ~~~~~~~~~~~~^^
  File "/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Task.py", line 800, in _resume
    self._run(self.timeout)
    ~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Task.py", line 404, in _run
    self._engine.run(timeout)
    ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Engine/Engine.py", line 724, in run
    self.runloop(timeout)
    ~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Engine/EPoll.py", line 158, in runloop
    client._handle_read(sname)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/Worker.py", line 430, in _handle_read
    msgline(self.key, msg, sname)
    ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/Worker.py", line 563, in _on_msgline
    self.eh.ev_read(self, key, sname, msg)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/clustershell-1.10.1/tests/TaskThreadJoinTest.py", line 112, in ev_read
    raise TestUnhandledException("you should see this exception")
TaskThreadJoinTest.TaskThreadJoinTest.testThreadTaskUnhandledException.<locals>.TestUnhandledException: you should see this exception
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
../nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
/nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
./nix/store/9qka33h9hr23ccxqdxncvzc7knpc76vd-python3.13-clustershell-1.10.1/lib/python3.13/site-packages/ClusterShell/Worker/fastsubprocess.py:309: DeprecationWarning: This process (pid=478) is multi-threaded, use of fork() may lead to deadlocks in the child.
  self.pid = os.fork()
.EEEE
======================================================================
ERROR: CLIClubakTest (unittest.loader._FailedTest.CLIClubakTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: CLIClubakTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/CLIClubakTest.py", line 10, in <module>
    from .TLib import *
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: CLIConfigTest (unittest.loader._FailedTest.CLIConfigTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: CLIConfigTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/CLIConfigTest.py", line 13, in <module>
    from .TLib import *
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: CLINodesetTest (unittest.loader._FailedTest.CLINodesetTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: CLINodesetTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/CLINodesetTest.py", line 11, in <module>
    from .TLib import *
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: DefaultsTest (unittest.loader._FailedTest.DefaultsTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: DefaultsTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/DefaultsTest.py", line 13, in <module>
    from .TLib import make_temp_file, make_temp_dir
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: MisusageTest (unittest.loader._FailedTest.MisusageTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: MisusageTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/MisusageTest.py", line 8, in <module>
    from .TLib import HOSTNAME
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: NodeSetGroupTest (unittest.loader._FailedTest.NodeSetGroupTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: NodeSetGroupTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/NodeSetGroupTest.py", line 11, in <module>
    from .TLib import *
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: TaskLocalTest (unittest.loader._FailedTest.TaskLocalTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: TaskLocalTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/TaskLocalTest.py", line 14, in <module>
    from .TaskLocalMixin import TaskLocalMixin
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: TaskTimerTest (unittest.loader._FailedTest.TaskTimerTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: TaskTimerTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/TaskTimerTest.py", line 11, in <module>
    from .TLib import HOSTNAME
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: TreeTaskTest (unittest.loader._FailedTest.TreeTaskTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: TreeTaskTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/TreeTaskTest.py", line 14, in <module>
    from .TLib import HOSTNAME, make_temp_file
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: TreeTopologyTest (unittest.loader._FailedTest.TreeTopologyTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: TreeTopologyTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/TreeTopologyTest.py", line 20, in <module>
    from .TLib import make_temp_file
ImportError: attempted relative import with no known parent package


======================================================================
ERROR: WorkerExecTest (unittest.loader._FailedTest.WorkerExecTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: WorkerExecTest
Traceback (most recent call last):
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 403, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/unittest/loader.py", line 346, in _get_module_from_name
    __import__(name)
    ~~~~~~~~~~^^^^^^
  File "/build/clustershell-1.10.1/tests/WorkerExecTest.py", line 9, in <module>
    from .TLib import HOSTNAME, make_temp_file, make_temp_filename, make_temp_dir
ImportError: attempted relative import with no known parent package


----------------------------------------------------------------------
Ran 324 tests in 57.204s

FAILED (errors=11, skipped=9)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

@alexvorobiev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584151
