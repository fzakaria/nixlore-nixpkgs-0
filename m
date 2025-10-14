From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.sh (march)
Date: Tue, 14 Oct 2025 15:53:54 +0000
Message-ID: <451983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451983
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

march and mtune rebuild

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pll4yik7ddkll2p754801ns503vc8pnj-source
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
Successfully built sh-2.2.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sh-2.2.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed sh-2.2.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/g27i3alqicqrcwm3mbyymybrnb7hfzb6-python3.12-sh-2.2.2
checking for references to /build/ in /nix/store/g27i3alqicqrcwm3mbyymybrnb7hfzb6-python3.12-sh-2.2.2...
patching script interpreter paths in /nix/store/g27i3alqicqrcwm3mbyymybrnb7hfzb6-python3.12-sh-2.2.2
stripping (with command strip and flags -S -p) in  /nix/store/g27i3alqicqrcwm3mbyymybrnb7hfzb6-python3.12-sh-2.2.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/qhaq4zfa93w7ghdn6zkd7hds2qsb97q3-python3.12-sh-2.2.2-dist
checking for references to /build/ in /nix/store/qhaq4zfa93w7ghdn6zkd7hds2qsb97q3-python3.12-sh-2.2.2-dist...
patching script interpreter paths in /nix/store/qhaq4zfa93w7ghdn6zkd7hds2qsb97q3-python3.12-sh-2.2.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhasepython3.12
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_no_fd_leak\)\ and\ not\ \(test_piped_exception1\)\ and\ not\ \(test_piped_exception2\)\ and\ not\ \(test_unicode_path\)\ and\ not\ \(test_environment\)\ and\ not\ \(test_general_signal\) tests
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
collecting ... ^Mcollecting 0 items                                                             ^Mcollected 183 items / 5 deselected / 178 selected                              

tests/sh_test.py .........................F............................. [ 30%]
................................................s....................... [ 71%]
...................................................                      [100%]

=================================== FAILURES ===================================
________________ FunctionalTests.test_done_callback_no_deadlock ________________

self = <tests.sh_test.FunctionalTests testMethod=test_done_callback_no_deadlock>

        def test_done_callback_no_deadlock(self):
            import time
    
            py = create_tmp_test(
                """
    from sh import sleep
    
    def done(cmd, success, exit_code):
        print(cmd, success, exit_code)
    
    sleep('1', _done=done)
    """
            )
    
            p = python(py.name, _bg=True, _timeout=2)
    
            # do a little setup to prove that a command with a _done callback is run
            # in the background
            wait_start = time.time()
>           p.wait()

tests/sh_test.py:2746: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = , timeout = None

    def wait(self, timeout=None):
        """waits for the running command to finish.  this is called on all
        running commands, eventually, except for ones that run in the background
    
        if timeout is a number, it is the number of seconds to wait for the process to
        resolve. otherwise block on wait.
    
        this function can raise a TimeoutException, either because of a `_timeout` on
        the command itself as it was
        launched, or because of a timeout passed into this method.
        """
        if not self._waited_until_completion:
            # if we've been given a timeout, we need to poll is_alive()
            if timeout is not None:
                waited_for = 0
                sleep_amt = 0.1
                alive = False
                exit_code = None
                if timeout < 0:
                    raise RuntimeError("timeout cannot be negative")
    
                # while we still have time to wait, run this loop
                # notice that alive and exit_code are only defined in this loop, but
                # the loop is also guaranteed to run, defining them, given the
                # constraints that timeout is non-negative
                while waited_for <= timeout:
                    alive, exit_code = self.process.is_alive()
    
                    # if we're alive, we need to wait some more, but let's sleep
                    # before we poll again
                    if alive:
                        time.sleep(sleep_amt)
                        waited_for += sleep_amt
    
                    # but if we're not alive, we're done waiting
                    else:
                        break
    
                # if we've made it this far, and we're still alive, then it means we
                # timed out waiting
                if alive:
                    raise TimeoutException(None, self.ran)
    
                # if we didn't time out, we fall through and let the rest of the code
                # handle exit_code. notice that we set _waited_until_completion here,
                # only if we didn't time out. this allows us to re-wait again on
                # timeout, if we catch the TimeoutException in the parent frame
                self._waited_until_completion = True
    
            else:
                exit_code = self.process.wait()
                self._waited_until_completion = True
    
            if self.process.timed_out:
                # if we timed out, our exit code represents a signal, which is
...................................................                      [100%]

=================================== FAILURES ===================================
________________ FunctionalTests.test_done_callback_no_deadlock ________________

self = <tests.sh_test.FunctionalTests testMethod=test_done_callback_no_deadlock>

        def test_done_callback_no_deadlock(self):
            import time
    
            py = create_tmp_test(
                """
    from sh import sleep
    
    def done(cmd, success, exit_code):
        print(cmd, success, exit_code)
    
    sleep('1', _done=done)
    """
            )
    
            p = python(py.name, _bg=True, _timeout=2)
    
            # do a little setup to prove that a command with a _done callback is run
            # in the background
            wait_start = time.time()
>           p.wait()

tests/sh_test.py:2746: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = , timeout = None

    def wait(self, timeout=None):
        """waits for the running command to finish.  this is called on all
        running commands, eventually, except for ones that run in the background
    
        if timeout is a number, it is the number of seconds to wait for the process to
        resolve. otherwise block on wait.
    
        this function can raise a TimeoutException, either because of a `_timeout` on
        the command itself as it was
        launched, or because of a timeout passed into this method.
        """
        if not self._waited_until_completion:
            # if we've been given a timeout, we need to poll is_alive()
            if timeout is not None:
                waited_for = 0
                sleep_amt = 0.1
                alive = False
                exit_code = None
                if timeout < 0:
                    raise RuntimeError("timeout cannot be negative")
    
                # while we still have time to wait, run this loop
                # notice that alive and exit_code are only defined in this loop, but
                # the loop is also guaranteed to run, defining them, given the
                # constraints that timeout is non-negative
                while waited_for <= timeout:
                    alive, exit_code = self.process.is_alive()
    
                    # if we're alive, we need to wait some more, but let's sleep
                    # before we poll again
                    if alive:
                        time.sleep(sleep_amt)
                        waited_for += sleep_amt
    
                    # but if we're not alive, we're done waiting
                    else:
                        break
    
                # if we've made it this far, and we're still alive, then it means we
                # timed out waiting
                if alive:
                    raise TimeoutException(None, self.ran)
    
                # if we didn't time out, we fall through and let the rest of the code
                # handle exit_code. notice that we set _waited_until_completion here,
                # only if we didn't time out. this allows us to re-wait again on
                # timeout, if we catch the TimeoutException in the parent frame
                self._waited_until_completion = True
    
            else:
                exit_code = self.process.wait()
                self._waited_until_completion = True
    
            if self.process.timed_out:
                # if we timed out, our exit code represents a signal, which is
                # negative, so let's make it positive to store in our
                # TimeoutException
>               raise TimeoutException(-exit_code, self.ran)
E               sh.TimeoutException

sh.py:793: TimeoutException
=============================== warnings summary ===============================
tests/sh_test.py: 158 warnings
  /build/source/sh.py:1986: DeprecationWarning: This process (pid=160) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/sh_test.py::FunctionalTests::test_unchecked_producer_failure
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 192
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_2: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmpcw9lb1fi
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_signal_group
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 207
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGKILL: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmp_piucc4f
  
    STDOUT:
  211
  207
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_grandchild_no_sighup
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 216
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGKILL: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmp_piucc4f
  
    STDOUT:
  220
  216
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_fg_env
tests/sh_test.py::FunctionalTests::test_fg
tests/sh_test.py::FunctionalTests::test_fg_exc
  <frozen os>:888: DeprecationWarning: This process (pid=160) is multi-threaded, use of fork() may lead to deadlocks in the child.

tests/sh_test.py::FunctionalTests::test_done_callback_no_deadlock
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 335
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGKILL: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmpqn1v0hpp
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_stdout_callback_kill
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 361
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGKILL: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 -u /build/tmpny7e3m48
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_signal_exception
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 441
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGTERM: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmp9cis70_1
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_unchecked_pipeline_failure
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 457
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_2: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmp2hz28mm8
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_bad_sig_raise_exception
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 547
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGSYS: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmpykbx2ex4
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_done_cb_exc
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 639
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_1: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmpj_55ipf5
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_stdout_callback_terminate
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 654
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.SignalException_SIGTERM: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 -u /build/tmpr8g5izck
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_fg_alternative
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread STDIN thread for pid 664
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2597, in input_thread
      done = stdin.write()
             ^^^^^^^^^^^^^
    File "/build/source/sh.py", line 2910, in write
      chunk = self.get_chunk()
              ^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 2851, in fn
      chunk = stdin.read(bufsize)
              ^^^^^^^^^^^^^^^^^^^
    File "/nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/capture.py", line 227, in read
      raise OSError(
  OSError: pytest: reading from stdin while output is captured!  Consider using `-s`.
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

tests/sh_test.py::FunctionalTests::test_exit_code_with_hasattr
  /nix/store/6xpcns61yachm9vhdbrhvfvx566aiw33-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/threadexception.py:82: PytestUnhandledThreadExceptionWarning: Exception in thread background thread for pid 1250
  
  Traceback (most recent call last):
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
      self.run()
    File "/nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/lib/python3.12/threading.py", line 1012, in run
      self._target(*self._args, **self._kwargs)
    File "/build/source/sh.py", line 1642, in wrap
      fn(*rgs, **kwargs)
    File "/build/source/sh.py", line 2647, in background_thread
      handle_exit_code(exit_code)
    File "/build/source/sh.py", line 2338, in fn
      return self.command.handle_command_exit_code(exit_code)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/build/source/sh.py", line 823, in handle_command_exit_code
      raise exc
  sh.ErrorReturnCode_3: 
  
    RAN: /nix/store/rqlj652nb7piqmrrpvnf2xb6ii756nda-python3-3.12.11/bin/python3.12 /build/tmp5ci8x82d
  
    STDOUT:
  
  
    STDERR:
  
  
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/sh_test.py::FunctionalTests::test_done_callback_no_deadlock - sh.TimeoutException
= 1 failed, 176 passed, 1 skipped, 5 deselected, 173 warnings in 103.23s (0:01:43) =
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250815.ad7196a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fbnlawcsvls3033n9ddi81grgw030881-source`
```
### Notify maintainers

@siriobalmelli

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451983
