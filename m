From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-test-driver: drop unneeded qemu dep
Date: Sat, 23 May 2026 21:11:30 +0000
Message-ID: <523313.r4351441357@nixpkgs.nixlore.dev>
In-Reply-To: <523313@nixpkgs.nixlore.dev>
References: <523313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523313#pullrequestreview-4351441357
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While I fully agree that this change makes sense and would be the right thing to do, we do have some tests that seemingly assume that a qemu package is available in the runner's context.

For instance, `nixosTests.systemd-initrd-simple` fails like this:
```
machine: (finished: waiting for the VM to power off, in 1.36 seconds)
!!! Test "growfs works" failed with error: "[Errno 2] No such file or directory: 'qemu-img'"
cleanup
(finished: cleanup, in 0.00 seconds)
Traceback (most recent call last):
  File "/nix/store/mfs9nam0xl6cghhrwcrp4c8rrmy0zilv-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/mfs9nam0xl6cghhrwcrp4c8rrmy0zilv-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py", line 183, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/mfs9nam0xl6cghhrwcrp4c8rrmy0zilv-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 434, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/mfs9nam0xl6cghhrwcrp4c8rrmy0zilv-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 392, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 32, in <module>
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 414, in check_call
    retcode = call(*popenargs, **kwargs)
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 395, in call
    with Popen(*popenargs, **kwargs) as p:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1991, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'qemu-img'
```
I believe we'd need to check which VM-tests have that assumption. Not sure if I have a good idea on how to communicate this to downstream users.
