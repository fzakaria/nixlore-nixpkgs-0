From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fritzconnection: fix tests on Darwin
Date: Tue, 04 Nov 2025 04:35:49 +0000
Message-ID: <457962.rc2488626025@nixpkgs.nixlore.dev>
In-Reply-To: <457962.rc2488601997@nixpkgs.nixlore.dev>
References: <457962@nixpkgs.nixlore.dev> <457962.rc2488601997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457962#discussion_r2488626025
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
> @@ -39,8 +40,14 @@ buildPythonPackage rec {
>    disabledTestPaths = [
>      # Functional tests require network access
>      "fritzconnection/tests/test_functional.py"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Fails on macOS due to local networking restrictions
> +    "fritzconnection/tests/test_fritzmonitor.py::test_terminate_thread_on_failed_reconnection[data7-5-5-False]"

I can, 100%, with `sandbox = false` or `sandbox = restricted`. Perhaps machine speed has something to do with it. (I'm using a speedy M3 Max), though Hydra showing the same error would argue against that.

With `sandbox=restricted`:
```sh
=========================== short test summary info ============================
FAILED fritzconnection/tests/test_fritzmonitor.py::test_terminate_thread_on_failed_reconnection[data7-5-5-False] - assert True is False
FAILED fritzconnection/tests/test_fritzmonitor.py::test_restart_failed_monitor - assert True is False
================== 2 failed, 400 passed, 10 skipped in 1.96s ===================
error: builder for '/nix/store/kviik1lr4hcw6ns78v8i1lqp87k44zcs-python3.12-fritzconnection-1.15.0.drv' failed with exit code 1;
       last 25 log lines:
       >         started again. Starting the same instance twice does (and should)
       >         not work. See test_start_twice(). But after a failed reconnect (a
       >         lost connection) the same instance without calling stop()
       >         """
       >         socket = MockReconnectFailSocket(
       >             mock_data=["first\n", "", "second\n"], timeouts=16
       >         )  # just some timeouts
       >         fm = FritzMonitor()
       >         fm.start(
       >             sock=socket, reconnect_delay=0.001, reconnect_tries=5
       >         )  # set default explicit for clarity
       >         # give socket some time to lose connection:
       >         time.sleep(0.01)
       > >       assert fm.is_alive is False
       > E       assert True is False
       > E        +  where True = <fritzconnection.core.fritzmonitor.FritzMonitor object at 0x1058e5b50>.is_alive
       >
       > fm         = <fritzconnection.core.fritzmonitor.FritzMonitor object at 0x1058e5b50>
       > socket     = <fritzconnection.tests.test_fritzmonitor.MockReconnectFailSocket object at 0x1058e6bd0>
       >
       > /nix/var/nix/builds/nix-build-python3.12-fritzconnection-1.15.0.drv-0/b/source/fritzconnection/tests/test_fritzmonitor.py:385: AssertionError
       > =========================== short test summary info ============================
       > FAILED fritzconnection/tests/test_fritzmonitor.py::test_terminate_thread_on_failed_reconnection[data7-5-5-False] - assert True is False
       > FAILED fritzconnection/tests/test_fritzmonitor.py::test_restart_failed_monitor - assert True is False
       > ================== 2 failed, 400 passed, 10 skipped in 1.96s ===================
       For full logs, run 'nix log /nix/store/kviik1lr4hcw6ns78v8i1lqp87k44zcs-python3.12-fritzconnection-1.15.0.drv'.
```
With `sandbox=false`:
```sh
=========================== short test summary info ============================
FAILED fritzconnection/tests/test_fritzmonitor.py::test_terminate_thread_on_failed_reconnection[data7-5-5-False] - assert True is False
================== 1 failed, 401 passed, 10 skipped in 1.99s ===================
error: builder for '/nix/store/kviik1lr4hcw6ns78v8i1lqp87k44zcs-python3.12-fritzconnection-1.15.0.drv' failed with exit code 1;
       last 25 log lines:
       >         monitor has failed and the Thread must terminate itself.
       >         """
       >         mock_socket = MockReconnectFailSocket(data, timeouts=timeouts)
       >         fm = FritzMonitor()
       >         fm.start(sock=mock_socket, reconnect_delay=0.001, reconnect_tries=tries)
       >         # give thread some time:
       >         time.sleep(0.01)
       >         if success:
       >             assert fm.is_alive is True
       >         else:
       > >           assert fm.is_alive is False
       > E           assert True is False
       > E            +  where True = <fritzconnection.core.fritzmonitor.FritzMonitor object at 0x110362510>.is_alive
       >
       > data       = ['first\n', '', 'second\n']
       > fm         = <fritzconnection.core.fritzmonitor.FritzMonitor object at 0x110362510>
       > mock_socket = <fritzconnection.tests.test_fritzmonitor.MockReconnectFailSocket object at 0x1103621e0>
       > success    = False
       > timeouts   = 5
       > tries      = 5
       >
       > /nix/var/nix/builds/nix-build-python3.12-fritzconnection-1.15.0.drv-0/b/source/fritzconnection/tests/test_fritzmonitor.py:363: AssertionError
       > =========================== short test summary info ============================
       > FAILED fritzconnection/tests/test_fritzmonitor.py::test_terminate_thread_on_failed_reconnection[data7-5-5-False] - assert True is False
       > ================== 1 failed, 401 passed, 10 skipped in 1.99s ===================
       For full logs, run 'nix log /nix/store/kviik1lr4hcw6ns78v8i1lqp87k44zcs-python3.12-fritzconnection-1.15.0.drv'.
```
From Hydra:
```sh
=========================== short test summary info ============================
FAILED fritzconnection/tests/test_fritzmonitor.py::test_terminate_thread_on_failed_reconnection[data7-5-5-False] - assert True is False
FAILED fritzconnection/tests/test_fritzmonitor.py::test_restart_failed_monitor - assert True is False
```
