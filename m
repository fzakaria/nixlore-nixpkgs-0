From: "arnaudcoj" <arnaudcoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.raspberryPi.mbedtls_4
Date: Sun, 14 Jun 2026 11:10:46 +0000
Message-ID: <531616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531616
X-GitHub-Login: arnaudcoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build '<nixpkgs>' -I nixpkgs=channel:nixos-26.05 -A pkgsCross.raspberryPi.mbedtls_4`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[325/846] Generating suites/test_suite_psa_crypto_generate_key.generated.data, suites/test_suite_psa_crypto_low_hash.generated.data, suites/test_suite_psa_crypto_not_supported.generated.data, suites/test_suite_psa_crypto_op_fail.generated.data, suites/test_suite_psa_crypto_storage_format.current.data, suites/test_suite_psa_crypto_storage_format.v0.data
FAILED: [code=1] tf-psa-crypto/tests/suites/test_suite_psa_crypto_generate_key.generated.data tf-psa-crypto/tests/suites/test_suite_psa_crypto_low_hash.generated.data tf-psa-crypto/tests/suites/test_suite_psa_crypto_not_supported.generated.data tf-psa-crypto/tests/suites/test_suite_psa_crypto_op_fail.generated.data tf-psa-crypto/tests/suites/test_suite_psa_crypto_storage_format.current.data tf-psa-crypto/tests/suites/test_suite_psa_crypto_storage_format.v0.data /build/source/build/tf-psa-crypto/tests/suites/test_suite_psa_crypto_generate_key.generated.data /build/source/build/tf-psa-crypto/tests/suites/test_suite_psa_crypto_low_hash.generated.data /build/source/build/tf-psa-crypto/tests/suites/test_suite_psa_crypto_not_supported.generated.data /build/source/build/tf-psa-crypto/tests/suites/test_suite_psa_crypto_op_fail.generated.data /build/source/build/tf-psa-crypto/tests/suites/test_suite_psa_crypto_storage_format.current.data /build/source/build/tf-psa-crypto/tests/suites/test_suite_psa_crypto_storage_format.v0.data 
cd /build/source/tf-psa-crypto && /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13 /build/source/tf-psa-crypto/framework/scripts/generate_psa_tests.py --directory /build/source/build/tf-psa-crypto/tests/suites
Traceback (most recent call last):
  File "/build/source/tf-psa-crypto/framework/scripts/generate_psa_tests.py", line 870, in <module>
    test_data_generation.main(sys.argv[1:], __doc__, PSATestGenerator)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/test_data_generation.py", line 249, in main
    generator.generate_target(target)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/build/source/tf-psa-crypto/framework/scripts/generate_psa_tests.py", line 866, in generate_target
    super().generate_target(name, self.info)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/test_data_generation.py", line 179, in generate_target
    self.write_test_data_file(name, test_cases)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/test_data_generation.py", line 170, in write_test_data_file
    test_case.write_data_file(filename, test_cases)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/test_case.py", line 151, in write_data_file
    write_data_stream(out, test_cases, caller)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/test_case.py", line 138, in write_data_stream
    for tc in test_cases:
              ^^^^^^^^^^
  File "/build/source/tf-psa-crypto/framework/scripts/generate_psa_tests.py", line 715, in all_test_cases
    if key.location_value() != 0:
       ~~~~~~~~~~~~~~~~~~^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/psa_storage.py", line 187, in location_value
    return self.lifetime.value() >> 8
           ~~~~~~~~~~~~~~~~~~~^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/psa_storage.py", line 90, in value
    self.update_cache()
    ~~~~~~~~~~~~~~~~~^^
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/psa_storage.py", line 62, in update_cache
    values = c_build_helper.get_c_expression_values(
        'unsigned long', '%lu',
    ...<3 lines>...
        """,
        include_path=includes) #type: List[str]
  File "/build/source/tf-psa-crypto/framework/scripts/mbedtls_framework/c_build_helper.py", line 172, in get_c_expression_values
    output = subprocess.check_output([exe_name])
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 554, in run
    with Popen(*popenargs, **kwargs) as process:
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
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1876, in _execute_child
    self._posix_spawn(args, executable, env, restore_signals, close_fds,
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                      p2cread, p2cwrite,
                      ^^^^^^^^^^^^^^^^^^
                      c2pread, c2pwrite,
                      ^^^^^^^^^^^^^^^^^^
                      errread, errwrite)
                      ^^^^^^^^^^^^^^^^^^
  File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1820, in _posix_spawn
    self.pid = os.posix_spawn(executable, args, env, **kwargs)
               ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 8] Exec format error: '/build/tmp--7ym_mkfp'

[...]

ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/2lqkhwc4n61v0kqf5nyzva3s1bxnxn8r-mbedtls-armv6l-unknown-linux-gnueabihf-4.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/spc3kvk96y7yl313n89mc7kbzr3bx06v-mbedtls-armv6l-unknown-linux-gnueabihf-4.1.0
       Last 25 log lines:
       >                         gid, gids, uid, umask,
       >                         ^^^^^^^^^^^^^^^^^^^^^^
       >                         start_new_session, process_group)
       >                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1876, in _execute_child
       >     self._posix_spawn(args, executable, env, restore_signals, close_fds,
       >     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                       p2cread, p2cwrite,
       >                       ^^^^^^^^^^^^^^^^^^
       >                       c2pread, c2pwrite,
       >                       ^^^^^^^^^^^^^^^^^^
       >                       errread, errwrite)
       >                       ^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1820, in _posix_spawn
       >     self.pid = os.posix_spawn(executable, args, env, **kwargs)
       >                ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > OSError: [Errno 8] Exec format error: '/build/tmp--7ym_mkfp'
       > [326/846] Building C object tf-psa-crypto/tests/CMakeFiles/test_suite_bignum_mod.generated.dir/test_suite_bignum_mod.generated.c.o
       > [327/846] Building C object tf-psa-crypto/tests/CMakeFiles/test_suite_bignum_mod_raw.generated.dir/test_suite_bignum_mod_raw.generated.c.o
       > [328/846] Building C object tf-psa-crypto/tests/CMakeFiles/test_suite_config.psa_boolean.dir/test_suite_config.psa_boolean.c.o
       > [329/846] Building C object tf-psa-crypto/programs/test/CMakeFiles/benchmark.dir/benchmark.c.o
       > [330/846] Building C object tf-psa-crypto/programs/psa/CMakeFiles/psa_constant_names.dir/psa_constant_names.c.o
       > [331/846] Building C object tf-psa-crypto/tests/CMakeFiles/test_suite_bignum_core.generated.dir/test_suite_bignum_core.generated.c.o
       > [332/846] Building C object tf-psa-crypto/tests/CMakeFiles/test_suite_bignum.generated.dir/test_suite_bignum.generated.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/2lqkhwc4n61v0kqf5nyzva3s1bxnxn8r-mbedtls-armv6l-unknown-linux-gnueabihf-4.1.0.drv
```
### Additional context

I was trying to upgrade my rpi 1b+ to 26.05 with pihole-ftl, but cross-compile fails on mbedtls_4

I then tried the nix-build command above and reproduced the issue

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@raphaelr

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531616
