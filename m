From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pyrate-limiter (dependency)
Date: Wed, 05 Nov 2025 14:07:00 +0000
Message-ID: <458830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458830
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

updated today from revision d5faa84122bc0a1fd5d378492efce4e289f8eac1 to revision 12c1f0253aa9a54fdf8ec8aecaafada64a111e24, seems a dependency of a dependency of lutris ([pyrate-limiter](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyrate-limiter/default.nix)) is failing to pass some of its tests.

I cant tell if the last hydra failure for the package was the same thing or not but that also failed.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/312583520

### Relevant log output
```console
sudo nixos-rebuild switch --flake /home/birdee/birdeeSystems\#birdee@nestOS
[sudo] password for birdee:
warning: Git tree '/home/birdee/birdeeSystems' is dirty
building the system configuration...
warning: Git tree '/home/birdee/birdeeSystems' is dirty
error: Cannot build '/nix/store/rxr5hq8vrq9xgn6ay598py2hdq7fzak8-python3.13-pyrate-limiter-3.9.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0mzcb0zcbxarl7cjmpc41b84q9rj1vi7-python3.13-pyrate-limiter-3.9.0
         /nix/store/7vd3hr2paarr7lhm9z7ispv3l1f4hfa6-python3.13-pyrate-limiter-3.9.0-dist
       Last 25 log lines:
       > tests/test_bucket_all.py::test_bucket_02[clock0-create_mp_bucket]
       >   /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=238) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > tests/test_bucket_all.py::test_bucket_leak[clock0-create_mp_bucket]
       >   /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=259) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > tests/test_bucket_factory.py::test_factory_leak[clock2-create_mp_bucket]
       > tests/test_bucket_factory.py::test_factory_leak[clock2-create_mp_bucket]
       >   /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=287) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > tests/test_bucket_factory.py::test_factory_leak[clock1-create_mp_bucket]
       > tests/test_bucket_factory.py::test_factory_leak[clock1-create_mp_bucket]
       >   /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=284) is multi-threaded, use of fork() may lead to deadlocks in the child.
       >     self.pid = os.fork()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_bucket_all.py::test_bucket_waiting[clock2-create_in_memory_bucket] - assert True is False
       > FAILED tests/test_bucket_all.py::test_bucket_waiting[clock0-create_async_redis_bucket] - assert True is False
       > FAILED tests/test_bucket_all.py::test_bucket_leak[clock1-create_sqlite_bucket] - assert 89 == 100
       > FAILED tests/test_bucket_factory.py::test_factory_leak[clock2-create_sqlite_bucket] - assert 2 == 3
       > =========== 4 failed, 609 passed, 199 warnings in 169.48s (0:02:49) ============
       For full logs, run:
         nix log /nix/store/rxr5hq8vrq9xgn6ay598py2hdq7fzak8-python3.13-pyrate-limiter-3.9.0.drv
error: Cannot build '/nix/store/knz7z5p85lcr9ygmj9n0wdb0ymv5cnm2-python3.13-moddb-0.12.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/92896n4jhzl5w8snrginzm6ki1v3nqc1-python3.13-moddb-0.12.0-dist
         /nix/store/9zlnm1hbsgm232pimbqdj61711zmdii9-python3.13-moddb-0.12.0
error: Cannot build '/nix/store/cj5zypcfld8mv44w8id34qgn65f8iaw7-lutris-unwrapped-0.5.19.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0lchhlwzf85kl3pag9ycvjszy6nx5w2g-lutris-unwrapped-0.5.19
error: Cannot build '/nix/store/f62pcwzk9fy5n5np0lm42pslqzy8ihqk-lutris-0.5.19.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6ci4ilbj3fb2lfjlvllx10xfmw5ls3ll-lutris-0.5.19
error: Cannot build '/nix/store/nyzina6i8yz4rxz041gml2snrgdfxsks-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xii3a01jx502w52lkplbbydnhcryy561-home-manager-path
error: Cannot build '/nix/store/7g1qa7nakx5n3p9vg333ddryc825i7dz-lutris-0.5.19-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5q84aalvc68yw0jbwg2jkyh1cg0n4pcy-lutris-0.5.19-fish-completions
error: Cannot build '/nix/store/lkg0lapb8rz8zg5yl9pjyvsp3vc69nw3-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xsszif3w4sd58hg54yl8yd8bpnfkv18y-man-paths
error: Cannot build '/nix/store/792y0y61chj5w7fbx7fh04sb9wvgn665-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sjmhnyhsk9igz320cdfa45blp78wkqrj-home-manager-generation
error: Cannot build '/nix/store/05kh68dp240bcq90knh0xi9rdz2adfg1-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/80m1h6x5vmvqpkpmwrhs1h65bjidcpsq-user-environment
error: Cannot build '/nix/store/31cb080qxqaz1x6mk103a3vgddcijwpc-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yhky5cbyng7n76m2y93gvkgz2zm72bzv-etc
error: Cannot build '/nix/store/fly0dxpcrypbaw76rbrpirsd0wh9kyqd-nixos-system-nestOS-25.11.20251104.12c1f02.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5svcqcafvgb49krdhpzl1bw7vcfc1dcv-nixos-system-nestOS-25.11.20251104.12c1f02
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/birdee/birdeeSystems#nixosConfigurations."birdee@nestOS".config.system.build.toplevel' --no-link' returned non-zero exit status 1.


--------------------------------------------------------------------------


nix log /nix/store/rxr5hq8vrq9xgn6ay598py2hdq7fzak8-python3.13-pyrate-limiter-3.9.0.drv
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
unpacking source archive /nix/store/6gg2mcb80frz9ss8bpakqxfn48viz5as-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_others.py"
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
Successfully built pyrate_limiter-3.9.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyrate_limiter-3.9.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed pyrate_limiter-3.9.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/0mzcb0zcbxarl7cjmpc41b84q9rj1vi7-python3.13-pyrate-limiter-3.9.0
checking for references to /build/ in /nix/store/0mzcb0zcbxarl7cjmpc41b84q9rj1vi7-python3.13-pyrate-limiter-3.9.0...
patching script interpreter paths in /nix/store/0mzcb0zcbxarl7cjmpc41b84q9rj1vi7-python3.13-pyrate-limiter-3.9.0
stripping (with command strip and flags -S -p) in  /nix/store/0mzcb0zcbxarl7cjmpc41b84q9rj1vi7-python3.13-pyrate-limiter-3.9.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/7vd3hr2paarr7lhm9z7ispv3l1f4hfa6-python3.13-pyrate-limiter-3.9.0-dist
checking for references to /build/ in /nix/store/7vd3hr2paarr7lhm9z7ispv3l1f4hfa6-python3.13-pyrate-limiter-3.9.0-dist...
patching script interpreter paths in /nix/store/7vd3hr2paarr7lhm9z7ispv3l1f4hfa6-python3.13-pyrate-limiter-3.9.0-dist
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
Check whether the following modules can be imported: pyrate_limiter
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
starting redis
waiting for redis to be ready
Could not connect to Valkey at /build/run/redis.sock: No such file or directory
pytest flags: -m pytest -k not\ \(test_limiter_01\) --numprocesses=16
============================= test session starts ==============================
platform linux -- Python 3.13.8, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.1.0, xdist-3.8.0
asyncio: mode=Mode.AUTO, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
^Mcreated: 16/16 workers^Minitialized: 1/16 workers^Minitialized: 2/16 workers^Minitialized: 3/16 workers^Minitialized: 4/16 workers^Minitialized: 5/16 workers^Minitialized: 6/16 workers^Minitialized: 7/16 worker>
........................................................................ [ 11%]
........................................................................ [ 23%]
..................................FF.................................... [ 35%]
........................................................................ [ 46%]
........................................................................ [ 58%]
........................................................................ [ 70%]
........................................................................ [ 82%]
........................................................................ [ 93%]
..F.................................F                                    [100%]
=================================== FAILURES ===================================
_____________ test_bucket_waiting[clock2-create_in_memory_bucket] ______________
[gw7] linux -- Python 3.13.8 /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13

clock = <pyrate_limiter.clocks.TimeAsyncClock object at 0x7ffff52d6660>
create_bucket = <function create_in_memory_bucket at 0x7ffff5368b80>

    @pytest.mark.asyncio
    async def test_bucket_waiting(clock: ClockSet, create_bucket):
        rates = [Rate(3, 500)]
        bucket = await create_bucket(rates)

        logger.info("Testing `bucket.waiting` with Bucket: %s, \nclock=%s", bucket, clock)

        bucket = BucketAsyncWrapper(bucket)

        async def create_item(weight: int = 1) -> RateItem:
            now = clock.now()

            if isawaitable(now):
                now = await now

            assert isinstance(now, int)
            return RateItem("item", now, weight)

        start = await get_now(clock)
        assert start > 0

        assert await bucket.waiting(await create_item()) == 0

        for _ in range(3):
            assert await bucket.put(await create_item()) is True
            # NOTE: sleep 100ms between each item
            await asyncio.sleep(0.1)

        end = await get_now(clock)
        assert end > 0

        elapsed = end - start
        assert elapsed > 0

        logger.info("Elapsed: %s", elapsed)
>       assert await bucket.put(await create_item()) is False
E       assert True is False

tests/test_bucket_all.py:164: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:pyrate_limiter:Testing `bucket.waiting` with Bucket: <pyrate_limiter.buckets.in_memory_bucket.InMemoryBucket object at 0x7ffff4c0e120>,
clock=<pyrate_limiter.clocks.TimeAsyncClock object at 0x7ffff52d6660>
INFO:pyrate_limiter:Elapsed: 300
------------------------------ Captured log call -------------------------------
INFO     pyrate_limiter:test_bucket_all.py:134 Testing `bucket.waiting` with Bucket: <pyrate_limiter.buckets.in_memory_bucket.InMemoryBucket object at 0x7ffff4c0e120>,
clock=<pyrate_limiter.clocks.TimeAsyncClock object at 0x7ffff52d6660>
INFO     pyrate_limiter:test_bucket_all.py:163 Elapsed: 300
____________ test_bucket_waiting[clock0-create_async_redis_bucket] _____________
[gw6] linux -- Python 3.13.8 /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13

clock = <pyrate_limiter.clocks.MonotonicClock object at 0x7ffff52d6270>
create_bucket = <function create_async_redis_bucket at 0x7ffff5368cc0>

    @pytest.mark.asyncio
    async def test_bucket_waiting(clock: ClockSet, create_bucket):
        rates = [Rate(3, 500)]
        bucket = await create_bucket(rates)

        logger.info("Testing `bucket.waiting` with Bucket: %s, \nclock=%s", bucket, clock)

        bucket = BucketAsyncWrapper(bucket)

        async def create_item(weight: int = 1) -> RateItem:
            now = clock.now()

            if isawaitable(now):
                now = await now

            assert isinstance(now, int)
            return RateItem("item", now, weight)

        start = await get_now(clock)
        assert start > 0

        assert await bucket.waiting(await create_item()) == 0

        for _ in range(3):
            assert await bucket.put(await create_item()) is True
            # NOTE: sleep 100ms between each item
            await asyncio.sleep(0.1)

        end = await get_now(clock)
        assert end > 0

        elapsed = end - start
        assert elapsed > 0

        logger.info("Elapsed: %s", elapsed)
        assert await bucket.put(await create_item()) is False

        availability = await bucket.waiting(await create_item())  # type: ignore
        assert isinstance(availability, int)
        logger.info("1 space available in: %s", availability)

        await asyncio.sleep(availability / 1000 - 0.03)
>       assert await bucket.put(await create_item()) is False
E       assert True is False

tests/test_bucket_all.py:171: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:pyrate_limiter:Testing `bucket.waiting` with Bucket: <pyrate_limiter.buckets.redis_bucket.RedisBucket object at 0x7ffff4bfa710>,
clock=<pyrate_limiter.clocks.MonotonicClock object at 0x7ffff52d6270>
INFO:pyrate_limiter:Elapsed: 301
INFO:pyrate_limiter:1 space available in: 198
------------------------------ Captured log call -------------------------------
INFO     pyrate_limiter:test_bucket_all.py:134 Testing `bucket.waiting` with Bucket: <pyrate_limiter.buckets.redis_bucket.RedisBucket object at 0x7ffff4bfa710>,
clock=<pyrate_limiter.clocks.MonotonicClock object at 0x7ffff52d6270>
INFO     pyrate_limiter:test_bucket_all.py:163 Elapsed: 301
INFO     pyrate_limiter:test_bucket_all.py:168 1 space available in: 198
________________ test_bucket_leak[clock1-create_sqlite_bucket] _________________
[gw8] linux -- Python 3.13.8 /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13

clock = <pyrate_limiter.clocks.TimeClock object at 0x7ffff52ab610>
create_bucket = <function create_sqlite_bucket at 0x7ffff5368e00>

    @pytest.mark.asyncio
    async def test_bucket_leak(clock: ClockSet, create_bucket):
        rates = [Rate(100, 3000)]
        bucket = BucketAsyncWrapper(await create_bucket(rates))

        while await bucket.count() < 200:
            await bucket.put(RateItem("item", await get_now(clock)))

        await bucket.leak(await get_now(clock))
>       assert await bucket.count() == 100
E       assert 89 == 100

tests/test_bucket_all.py:205: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:pyrate_limiter:SQLite db path: /build/pyrate_limiter_U844F.sqlite
INFO:pyrate_limiter.limiter_factory:table_name='pyrate-test-bucket-RDTCkGL2ju'
------------------------------ Captured log call -------------------------------
INFO     pyrate_limiter:conftest.py:96 SQLite db path: /build/pyrate_limiter_U844F.sqlite
INFO     pyrate_limiter.limiter_factory:limiter_factory.py:43 table_name='pyrate-test-bucket-RDTCkGL2ju'
________________ test_factory_leak[clock2-create_sqlite_bucket] ________________
[gw14] linux -- Python 3.13.8 /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13

clock = <pyrate_limiter.clocks.TimeAsyncClock object at 0x7ffff52d6660>
create_bucket = <function create_sqlite_bucket at 0x7ffff5368e00>

    @pytest.mark.asyncio
    async def test_factory_leak(clock, create_bucket):
        bucket1 = await create_bucket(DEFAULT_RATES)
        bucket2 = await create_bucket(DEFAULT_RATES)
        assert id(bucket1) != id(bucket2)

        factory = DemoBucketFactory(clock, auto_leak=True, b1=bucket1, b2=bucket2)
        assert len(factory.buckets) == 2
        logger.info("Factory initiated with %s buckets", len(factory.buckets))

        for item_name in ["b1", "b2", "a1"]:
            for _ in range(3):
                is_async = False
                item = factory.wrap_item(item_name)

                if isawaitable(item):
                    is_async = True
                    item = await item

                bucket = factory.get(item)
                put_ok = bucket.put(item)

                if isawaitable(put_ok):
                    is_async = True
                    put_ok = await put_ok

                assert put_ok
                sleep(0.1)

            if item_name == "b1":
>               assert await async_count(bucket1) == 3
E               assert 2 == 3

tests/test_bucket_factory.py:67: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:pyrate_limiter:SQLite db path: /build/pyrate_limiter_2C5PB.sqlite
INFO:pyrate_limiter.limiter_factory:table_name='pyrate-test-bucket-vmuuUZLcMS'
INFO:pyrate_limiter:SQLite db path: /build/pyrate_limiter_FUng9.sqlite
INFO:pyrate_limiter.limiter_factory:table_name='pyrate-test-bucket-HFdIXtK3zz'
INFO:pyrate_limiter:Factory initiated with 2 buckets
------------------------------ Captured log call -------------------------------
INFO     pyrate_limiter:conftest.py:96 SQLite db path: /build/pyrate_limiter_2C5PB.sqlite
INFO     pyrate_limiter.limiter_factory:limiter_factory.py:43 table_name='pyrate-test-bucket-vmuuUZLcMS'
INFO     pyrate_limiter:conftest.py:96 SQLite db path: /build/pyrate_limiter_FUng9.sqlite
INFO     pyrate_limiter.limiter_factory:limiter_factory.py:43 table_name='pyrate-test-bucket-HFdIXtK3zz'
INFO     pyrate_limiter:test_bucket_factory.py:45 Factory initiated with 2 buckets
=============================== warnings summary ===============================
tests/test_bucket_all.py: 2 warnings
tests/test_limiter.py: 14 warnings
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=248) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_factory.py::test_factory_01[clock2-create_mp_bucket]
tests/test_bucket_factory.py::test_factory_leak[clock0-create_mp_bucket]
tests/test_bucket_factory.py::test_factory_leak[clock0-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=279) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_factory.py: 1 warning
tests/test_limiter.py: 18 warnings
tests/test_multiprocessing.py: 17 warnings
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=276) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py: 1 warning
tests/test_limiter.py: 11 warnings
tests/test_multiprocessing.py: 17 warnings
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=244) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py::test_bucket_flush[create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=267) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py: 2 warnings
tests/test_limiter.py: 6 warnings
tests/test_multiprocessing.py: 17 warnings
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=256) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py: 1 warning
tests/test_limiter.py: 16 warnings
tests/test_multiprocessing.py: 16 warnings
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=251) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py: 1 warning
tests/test_bucket_factory.py: 1 warning
tests/test_limiter.py: 7 warnings
tests/test_multiprocessing.py: 34 warnings
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=272) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py::test_bucket_01[clock1-create_mp_bucket]
tests/test_bucket_all.py::test_bucket_01[clock2-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=235) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py::test_bucket_02[clock1-create_mp_bucket]
tests/test_bucket_all.py::test_bucket_02[clock2-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=241) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py::test_bucket_leak[clock1-create_mp_bucket]
tests/test_bucket_all.py::test_bucket_leak[clock2-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=263) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py::test_bucket_01[clock0-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=232) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py::test_bucket_02[clock0-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=238) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_all.py::test_bucket_leak[clock0-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=259) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_factory.py::test_factory_leak[clock2-create_mp_bucket]
tests/test_bucket_factory.py::test_factory_leak[clock2-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=287) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

tests/test_bucket_factory.py::test_factory_leak[clock1-create_mp_bucket]
tests/test_bucket_factory.py::test_factory_leak[clock1-create_mp_bucket]
  /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=284) is multi-threaded, use of fork() may lead to deadlocks in t>
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_bucket_all.py::test_bucket_waiting[clock2-create_in_memory_bucket] - assert True is False
FAILED tests/test_bucket_all.py::test_bucket_waiting[clock0-create_async_redis_bucket] - assert True is False
FAILED tests/test_bucket_all.py::test_bucket_leak[clock1-create_sqlite_bucket] - assert 89 == 100
FAILED tests/test_bucket_factory.py::test_factory_leak[clock2-create_sqlite_bucket] - assert 2 == 3
=========== 4 failed, 609 passed, 199 warnings in 169.48s (0:02:49) ============
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.11 (Xantusia), 25.11.20251023.d5faa84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/47pv0wn0z28s0raw7nwa1mlw9049r9fd-zrfsqn9i68kwvb6idjdfk5nhdbdcf6xk-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458830
