From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrate-limiter: tests cleanup
Date: Sat, 24 Oct 2026 14:50:50 +0000
Message-ID: <454074.c6385629316@nixpkgs.nixlore.dev>
In-Reply-To: <454074@nixpkgs.nixlore.dev>
References: <454074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454074#issuecomment-6385629316
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ython3.14-pyrate-limiter> [gw1] [100%] PASSED tests/test_multiprocessing.py::test_mp_bucket_failures
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> =================================== FAILURES ===================================
python3.14-pyrate-limiter> ________________________ test_limiter_async_factory_get ________________________
python3.14-pyrate-limiter> [gw7] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter>     @pytest.mark.asyncredis
python3.14-pyrate-limiter>     @pytest.mark.asyncio
python3.14-pyrate-limiter>     async def test_limiter_async_factory_get(
python3.14-pyrate-limiter>     ):
python3.14-pyrate-limiter>         pytest.importorskip("redis")
python3.14-pyrate-limiter>         factory = DemoAsyncGetBucketFactory()
python3.14-pyrate-limiter>         limiter = Limiter(
python3.14-pyrate-limiter>             factory,
python3.14-pyrate-limiter>             buffer_ms=5
python3.14-pyrate-limiter>         )
python3.14-pyrate-limiter>         item = "demo"
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter> >       await prefilling_bucket(limiter, 0.3, item)
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> tests/test_limiter.py:308:
python3.14-pyrate-limiter> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> limiter = <pyrate_limiter.limiter.Limiter object at 0x750425f98640>
python3.14-pyrate-limiter> sleep_interval = 0.3, item = 'demo'
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter>     async def prefilling_bucket(limiter: Limiter, sleep_interval: float, item: str):
python3.14-pyrate-limiter>         """Pre-filling bucket to the limit before testing
python3.14-pyrate-limiter>         the time cost might vary depending on the bucket's backend
python3.14-pyrate-limiter>         - For in-memory bucket, this should be less than a 1ms
python3.14-pyrate-limiter>         - For external bucket's source ie Redis, this mostly depends on the network latency
python3.14-pyrate-limiter>         """
python3.14-pyrate-limiter>         acquire_ok, cost = await async_acquire(limiter, item)
python3.14-pyrate-limiter>         logger.info("cost = %s", cost)
python3.14-pyrate-limiter> >       assert cost <= 50
python3.14-pyrate-limiter>                ^^^^^^^^^^
python3.14-pyrate-limiter> E       AssertionError
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> tests/helpers.py:80: AssertionError
python3.14-pyrate-limiter> ----------------------------- Captured stderr call -----------------------------
python3.14-pyrate-limiter> INFO:pyrate_limiter:cost = 69
python3.14-pyrate-limiter> ------------------------------ Captured log call -------------------------------
python3.14-pyrate-limiter> INFO     pyrate_limiter:helpers.py:79 cost = 69
python3.14-pyrate-limiter> ____________________ test_limiter_async_factory_get_weight0 ____________________
python3.14-pyrate-limiter> [gw2] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter>     @pytest.mark.asyncredis
python3.14-pyrate-limiter>     @pytest.mark.asyncio
python3.14-pyrate-limiter>     async def test_limiter_async_factory_get_weight0(
python3.14-pyrate-limiter>     ):
python3.14-pyrate-limiter>         pytest.importorskip("redis")
python3.14-pyrate-limiter>         factory = DemoAsyncGetBucketFactory()
python3.14-pyrate-limiter>         limiter = Limiter(
python3.14-pyrate-limiter>             factory,
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>             buffer_ms=5
python3.14-pyrate-limiter>         )
python3.14-pyrate-limiter>         item = "demo"
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>         logger.info("If weight = 0, it just passes thru")
python3.14-pyrate-limiter>         acquire_ok, cost = await async_acquire(limiter, item, blocking=True, weight=0)
python3.14-pyrate-limiter>         assert acquire_ok
python3.14-pyrate-limiter>         assert cost <= 10
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter> >       await prefilling_bucket(limiter, 0.3, item)
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> tests/test_limiter.py:282:
python3.14-pyrate-limiter> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> limiter = <pyrate_limiter.limiter.Limiter object at 0x742e5c7a58b0>
python3.14-pyrate-limiter> sleep_interval = 0.3, item = 'demo'
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter>     async def prefilling_bucket(limiter: Limiter, sleep_interval: float, item: str):
python3.14-pyrate-limiter>         """Pre-filling bucket to the limit before testing
python3.14-pyrate-limiter>         the time cost might vary depending on the bucket's backend
python3.14-pyrate-limiter>         - For in-memory bucket, this should be less than a 1ms
python3.14-pyrate-limiter>         - For external bucket's source ie Redis, this mostly depends on the network latency
python3.14-pyrate-limiter>         """
python3.14-pyrate-limiter>         acquire_ok, cost = await async_acquire(limiter, item)
python3.14-pyrate-limiter>         logger.info("cost = %s", cost)
python3.14-pyrate-limiter> >       assert cost <= 50
python3.14-pyrate-limiter>                ^^^^^^^^^^
python3.14-pyrate-limiter> E       AssertionError
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> tests/helpers.py:80: AssertionError
python3.14-pyrate-limiter> ----------------------------- Captured stderr call -----------------------------
python3.14-pyrate-limiter> INFO:pyrate_limiter:If weight = 0, it just passes thru
python3.14-pyrate-limiter> INFO:pyrate_limiter:cost = 114
python3.14-pyrate-limiter> ------------------------------ Captured log call -------------------------------
python3.14-pyrate-limiter> INFO     pyrate_limiter:test_limiter.py:276 If weight = 0, it just passes thru
python3.14-pyrate-limiter> INFO     pyrate_limiter:helpers.py:79 cost = 114
python3.14-pyrate-limiter> _____________________ test_factory_leak[create_mp_bucket] ______________________
python3.14-pyrate-limiter> [gw3] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter> create_bucket = <function create_mp_bucket at 0x753cdd64c9e0>
python3.14-pyrate-limiter> 
python3.14-pyrate-limiter>     @pytest.mark.asyncio
python3.14-pyrate-limiter>     async def test_factory_leak(create_bucket):
python3.14-pyrate-limiter>         bucket1 = await create_bucket([DEFAULT_RATES[0]])
python3.14-pyrate-limiter>         bucket2 = await create_bucket([DEFAULT_RATES[1]])
python3.14-pyrate-limiter>         assert id(bucket1) != id(bucket2)
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>         factory = DemoBucketFactory(auto_leak=True, b1=bucket1, b2=bucket2)
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>         assert len(factory.buckets) == 2
python3.14-pyrate-limiter>         logger.info("Factory initiated with %s buckets", len(factory.buckets))
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>         for item_name in ["b1", "b2", "a1"]:
python3.14-pyrate-limiter>             for _ in range(3):
python3.14-pyrate-limiter>                 is_async = False
python3.14-pyrate-limiter>                 item = factory.wrap_item(item_name)
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>                 if isawaitable(item):
python3.14-pyrate-limiter>                     is_async = True
python3.14-pyrate-limiter>                     item = await item
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>                 bucket = factory.get(item)
python3.14-pyrate-limiter>                 put_ok = bucket.put(item)
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>                 if isawaitable(put_ok):
python3.14-pyrate-limiter>                     is_async = True
python3.14-pyrate-limiter>                     put_ok = await put_ok
python3.14-pyrate-limiter>     
python3.14-pyrate-limiter>                 assert put_ok
python3.14-pyrate-limiter>                 sleep(0.1)
```
It seems like this PR causes those build failures sometimes (as far as I understand because of high load), due to re-enabling those tests.
