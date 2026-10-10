From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.debugpy
Date: Sat, 10 Oct 2026 17:20:05 +0000
Message-ID: <572553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572553
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On `aarch64-darwin`:
```sh
nix build nixpkgs/8edc0c72e3a38faf5434e40d1f19431125fe4b30#python314Packages.debugpy
```
### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/348902561

### Relevant log output
```console
=================================== FAILURES ===================================
______________________________ test_lldb_command _______________________________
[gw0] darwin -- Python 3.14.7 /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/bin/python3.14

acpp = <module 'add_code_to_python_process_under_test' from '/nix/store/y7prpv14kh2lcadn8m1bsll35n91qvca-python3.14-debugpy-1.8.22/lib/python3.14/site-packages/debugpy/_vendored/pydevd/pydevd_attach_to_process/add_code_to_python_process.py'>

    def test_lldb_command(acpp):
        target_dll = "/some/where/attach_linux_amd64.so"
        lldb_prepare = os.path.normpath(
            os.path.join(ATTACH_TO_PROCESS_DIR, "linux_and_mac", "lldb_prepare.py")
        )
        assert os.path.exists(lldb_prepare)

        with mock.patch.object(acpp, "get_target_filename", return_value=target_dll):
            with mock.patch.object(acpp.subprocess, "check_call") as check_call:
                acpp._run_python_code_lldb(4242, "print(1)", "not found", show_debug_info=7)

        check_call.assert_called_once()
        (cmd,), kwargs = check_call.call_args
        assert kwargs["shell"]

>       assert cmd.startswith("lldb --no-lldbinit --script-language Python ")
E       assert False
E        +  where False = <built-in method startswith of str object at 0x91c1bb200>('lldb --no-lldbinit --script-language Python ')
E        +    where <built-in method startswith of str object at 0x91c1bb200> = '/nix/store/yja9vfwqsq8y2mlxssvdal4niy5516c5-lldb-21.1.8/bin/lldb --no-lldbinit --script-language Python -o \'process ...attach "/some/where/attach_linux_amd64.so" 0 "print(1)" 7\' -o \'process detach\' -o \'script import os; os._exit(0)\''.startswith

tests/debugpy/server/test_add_code_to_python_process.py:120: AssertionError
---------------------------- Captured stdout setup -----------------------------


---------------------------- Captured stderr setup -----------------------------
I+00.018: Also logging to "/nix/var/nix/builds/nix-3681-2021799233/source/tests/_logs/3.14-64/tests/debugpy/server/test_add_code_to_python_process.py/test_lldb_command_gw0/tests-4937.log".

I+00.000: tests/debugpy/server/test_add_code_to_python_process.py::test_lldb_command started.

I+00.017: Environment:

          System paths:
              sys.executable: /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/bin/python3.14
              sys.prefix: /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7
              sys.base_prefix: /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7
              sys.real_prefix: <missing>
              site.getsitepackages(): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/site-packages
              site.getusersitepackages(): /homeless-shelter/.local/lib/python3.14/site-packages
              sys.path (site-packages): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/site-packages
                                        /nix/store/20i35znndn7iph8z7k4yxs11idbkmiv3-python3.14-zope-event-6.2/lib/python3.14/site-packages
                                        /nix/store/2j545dlbqc6sdw8y9gndjh3prkh8n41n-python3.14-untangle-1.2.1/lib/python3.14/site-packages
                                        /nix/store/4hxh1in9crq6hra00gxgmvp7ji343ylb-python3.14-zope-interface-8.2/lib/python3.14/site-packages
                                        /nix/store/5091q5r44zpnd6rw1kjs22kcj4vdmxhk-python3.14-wheel-0.47.0/lib/python3.14/site-packages
                                        /nix/store/74zq072r6an64bf2b566hpwybz5zkzak-python3.14-requests-2.34.2/lib/python3.14/site-packages
                                        /nix/store/7bqpmfvk7fx9brabg1nxcp3piy8cnz8y-python3.14-pluggy-1.6.0/lib/python3.14/site-packages
                                        /nix/store/7qy7wypakv9mnh611g8y9ranm97ba9ag-python3.14-blinker-1.9.0/lib/python3.14/site-packages
                                        /nix/store/85vnphw47agrh63k50gpdddanaqlnp9y-python3.14-toml-0.10.2/lib/python3.14/site-packages
                                        /nix/store/97lzmzwww6852v6g9ryfzw8qwhy2m7x6-python3.14-importlib-metadata-9.0.0/lib/python3.14/site-packages
                                        /nix/store/9j87lv531sgns2z7h3lw94si3i2r6lxb-python3.14-werkzeug-3.1.8/lib/python3.14/site-packages
                                        /nix/store/ba65hwvsf1h1r3mw000rrbvfsxz42pq6-python3.14-packaging-26.2/lib/python3.14/site-packages
                                        /nix/store/bjb6h5pk5s113xbjwcigfb83dvf0slvq-python3.14-iniconfig-2.3.0/lib/python3.14/site-packages
                                        /nix/store/bz4jpm9ymk9izfr10m6vsgcwkwazs0kl-python3.14-zipp-4.1.0/lib/python3.14/site-packages
                                        /nix/store/c02kixk5ajbwfbjgadwjjfdibzjxrn8i-python3.14-idna-3.18/lib/python3.14/site-packages
                                        /nix/store/caszxfy8nx27pqg3w8ays83zvhbd5j9s-python3.14-django-5.2.17/lib/python3.14/site-packages
                                        /nix/store/cp1hsk9pigafw8kz9xpa6s697019hlq1-python3.14-pytest-9.1.1/lib/python3.14/site-packages
                                        /nix/store/cp6vhcyg8bna8rrmnamn75ii070diafk-python3.14-setuptools-83.0.0/lib/python3.14/site-packages
                                        /nix/store/d2piwcslcxljsvysrk6ch98nn8xnbh59-python3.14-pytest-xdist-3.8.0/lib/python3.14/site-packages
                                        /nix/store/d91i6xz58an9gmdr1by5ys7xvr5h71rr-python3.14-pytest-timeout-2.4.0/lib/python3.14/site-packages
                                        /nix/store/d9vwz61z77vhxwiffddzz6nj7vydaljq-python3.14-click-8.3.3/lib/python3.14/site-packages
                                        /nix/store/fkf50zy6m3n4jvjwfm9mskzg1gph2b4c-python3.14-certifi-2026.06.17/lib/python3.14/site-packages
                                        /nix/store/hzd5qaminw1yrvc7qh520zwjqr178kgl-python3.14-itsdangerous-2.2.0/lib/python3.14/site-packages
                                        /nix/store/i34mr7yqggjms48pmy67i8j8c783w3gr-python3.14-execnet-2.1.2/lib/python3.14/site-packages
                                        /nix/store/iwgcrsrp4xzfwjbm94b6dcx1hqb62ynd-python3.14-sqlparse-0.5.5/lib/python3.14/site-packages
                                        /nix/store/jlj0pis39mjd0kc8k5kvi66z28ndywmy-python3.14-defusedxml-0.8.0rc2/lib/python3.14/site-packages
                                        /nix/store/kk7lnnik9h8v0cnfid3vhv7kmnqivfp8-python3.14-pygments-2.20.0/lib/python3.14/site-packages
                                        /nix/store/lcb9p8fdakcgn2i7kgnckgqbxp1fhkmm-python3.14-installer-1.0.1/lib/python3.14/site-packages
                                        /nix/store/lngpa3jfgidz0vnrvkrnq0xga0zf9m4i-python3.14-numpy-2.5.2/lib/python3.14/site-packages
                                        /nix/store/lqfmy241n92565i3mv4ygb3f49qqbsq2-python3.14-psutil-7.2.2/lib/python3.14/site-packages
                                        /nix/store/ms2br5kc6xnqv43zp7bb24f1mdgp5l9w-python3.14-typing-extensions-4.16.0/lib/python3.14/site-packages
                                        /nix/store/n45w3jzma66k1zwgb07yly89r4bfzn1f-python3.14-greenlet-3.5.3/lib/python3.14/site-packages
                                        /nix/store/q2jzqwbiwn2mh56yj9i7k4vzgb76a6di-python3.14-markupsafe-3.0.3/lib/python3.14/site-packages
                                        /nix/store/rcn988r1cbqgrjj20ahrlck4q6k81wzm-python3.14-gevent-26.5.0/lib/python3.14/site-packages
                                        /nix/store/rxrgpnhq3r0p02jbkmyg4803dmwx2v3w-python3.14-asgiref-3.11.1/lib/python3.14/site-packages
                                        /nix/store/vijxivrfq230srkvk50c60lmvcn2p8qw-python3.14-urllib3-2.7.0/lib/python3.14/site-packages
                                        /nix/store/vqf29cbb44a8z9zlb851bdmj33ib3z6h-python3.14-charset-normalizer-3.4.9/lib/python3.14/site-packages
                                        /nix/store/wn6avf8rlnvdrxmsnlfzx6f5f8a5cd9n-python3.14-jinja2-3.1.6/lib/python3.14/site-packages
                                        /nix/store/wyqviadnca4iymkwpc33ji8pvn60g0j5-python3.14-flask-3.1.3/lib/python3.14/site-packages
                                        /nix/store/x2mgrdgcb51jrrjy64jrkrxjr40sns8m-python3.14-pytest-retry-1.7.0/lib/python3.14/site-packages
                                        /nix/store/y7prpv14kh2lcadn8m1bsll35n91qvca-python3.14-debugpy-1.8.22/lib/python3.14/site-packages
              sysconfig.get_path('stdlib'): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14
              sysconfig.get_path('platstdlib'): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14
              sysconfig.get_path('purelib'): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/site-packages
              sysconfig.get_path('platlib'): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/site-packages
              sysconfig.get_path('include'): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/include/python3.14
              sysconfig.get_path('scripts'): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/bin
              sysconfig.get_path('data'): /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7
              os.__file__: /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/os.py
              threading.__file__: /nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib/python3.14/threading.py
              debugpy.__file__: /nix/store/y7prpv14kh2lcadn8m1bsll35n91qvca-python3.14-debugpy-1.8.22/lib/python3.14/site-packages/debugpy/__init__.py

          Installed packages:
              debugpy==1.8.22
              wheel==0.47.0
              packaging==26.2
              installer==1.0.1
              setuptools==83.0.0
              pytest==9.1.1
              iniconfig==2.3.0
              pluggy==1.6.0
              Pygments==2.20.0
              pytest-xdist==3.8.0
              execnet==2.1.2
              pytest-timeout==2.4.0
              pytest-retry==1.7.0
              importlib_metadata==9.0.0
              toml==0.10.2
              zipp==4.1.0
              psutil==7.2.2
              untangle==1.2.1
              defusedxml==0.8.0rc2
              Django==5.2.17
              asgiref==3.11.1
              typing_extensions==4.16.0
              sqlparse==0.5.5
              Flask==3.1.3
              click==8.3.3
              blinker==1.9.0
              itsdangerous==2.2.0
              Jinja2==3.1.6
              MarkupSafe==3.0.3
              Werkzeug==3.1.8
              gevent==26.5.0
              zope.event==6.2
              zope.interface==8.2
              greenlet==3.5.3
              numpy==2.5.2
              requests==2.34.2
              certifi==2026.6.17
              charset-normalizer==3.4.9
              idna==3.18
              urllib3==2.7.0

----------------------------- Captured stdout call -----------------------------
Running: /nix/store/yja9vfwqsq8y2mlxssvdal4niy5516c5-lldb-21.1.8/bin/lldb --no-lldbinit --script-language Python -o 'process attach --pid 4242' -o 'command script import "/nix/store/y7prpv14kh2lcadn8m1bsll35n91qvca-python3.14-debugpy-1.8.22/lib/python3.14/site-packages/debugpy/_vendored/pydevd/pydevd_attach_to_process/linux_and_mac/lldb_prepare.py"' -o 'load_lib_and_attach "/some/where/attach_linux_amd64.so" 0 "print(1)" 7' -o 'process detach' -o 'script import os; os._exit(0)'
--------------------------- Captured stderr teardown ---------------------------
I+00.029: pytest setup phase for tests/debugpy/server/test_add_code_to_python_process.py::test_lldb_command passed.

E+00.029: pytest call phase for tests/debugpy/server/test_add_code_to_python_process.py::test_lldb_command failed.

I+00.029: Dumping logs from "/nix/var/nix/builds/nix-3681-2021799233/source/tests/_logs/3.14-64/tests/debugpy/server/test_add_code_to_python_process.py/test_lldb_command_gw0"

I+00.029: Not logging to "/nix/var/nix/builds/nix-3681-2021799233/source/tests/_logs/3.14-64/tests/debugpy/server/test_add_code_to_python_process.py/test_lldb_command_gw0/tests-4937.log" anymore.

=============================== warnings summary ===============================
tests/watchdog/worker.py:127
  /nix/var/nix/builds/nix-3681-2021799233/source/tests/watchdog/worker.py:127: SyntaxWarning: 'return' in a 'finally' block
    return

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/debugpy/server/test_add_code_to_python_process.py::test_lldb_command - assert False
====== 1 failed, 965 passed, 126 skipped, 1 warning in 800.45s (0:13:20) =======
0.00s - Debugger warning: It seems that frozen modules are being used, which may
0.00s - make the debugger miss breakpoints. Please pass -Xfrozen_modules=off
0.00s - to python to disable frozen modules.
0.00s - Note: Debugging will proceed. Set PYDEVD_DISABLE_FILE_VALIDATION=1 to disable this validation.
I+00.949: Allocated port 5678 for worker 0

I+00.949: Allocated port 5679 for worker 0

I+00.955: debugpy and pydevd logs will be under /nix/var/nix/builds/nix-3681-2021799233/source/tests/_logs/3.14-64
```
### Additional context

The log output I pasted above doesn't appear in the Hydra job I linked above (that job looks to have timed out); it looks like there is a Hydra job for `python313Packages.debugpy` that has a similar error log to what I'm seeing, though: https://hydra.nixos.org/build/348897437/step/1/log

There is also an older issue #469582 about a build failure in `python313Packages.debugpy`, but that seems unrelated: it's about a hanging test, not the failing `test_lldb_command` test I see here.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.22.5) 2.35.2`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers

@kira-bruneau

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572553
