From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Fri, 18 Sep 2026 11:05:35 +0000
Message-ID: <548530.rc4046144096@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3741258175@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3741258175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r4046144096
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dispatcharr.nix b/nixos/modules/services/web-apps/dispatcharr.nix
> @@ -0,0 +1,276 @@
> [...]
> +    ];
> +    DISPATCHARR_STATE_DIRECTORY = cfg.dataDir;
> +    DISPATCHARR_DATA_DIRECTORY = "${cfg.dataDir}/data";
> +    DISPATCHARR_PLUGINS_DIR = "${cfg.dataDir}/data/plugins";
> +    # Redis settings are read from environment variables by upstream.
> +    REDIS_HOST = "localhost";
> +    REDIS_PORT = toString config.services.redis.servers.dispatcharr.port;
> +    REDIS_DB = "0";

[Currently no](https://github.com/Dispatcharr/Dispatcharr/issues/1427), but [a PR](https://github.com/Dispatcharr/Dispatcharr/pull/1428) is in progress.

When using this implementation on my host, I'm getting timeouts:
```
wrz 16 19:49:07 thor daphne[3167555]: Traceback (most recent call last):
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/zxs6mb5qpbsd5qvh642i5y6qd2dvn33n-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/asyncio/connection.py", line 783, in read_response
wrz 16 19:49:07 thor daphne[3167555]:     response = await self._parser.read_response(
wrz 16 19:49:07 thor daphne[3167555]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:         disable_decoding=disable_decoding, push_request=push_request
wrz 16 19:49:07 thor daphne[3167555]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:     )
wrz 16 19:49:07 thor daphne[3167555]:     ^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/zxs6mb5qpbsd5qvh642i5y6qd2dvn33n-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/_parsers/resp3.py", line 185, in read_response
wrz 16 19:49:07 thor daphne[3167555]:     response = await self._read_response(
wrz 16 19:49:07 thor daphne[3167555]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:         disable_decoding=disable_decoding, push_request=push_request
wrz 16 19:49:07 thor daphne[3167555]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:     )
wrz 16 19:49:07 thor daphne[3167555]:     ^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/zxs6mb5qpbsd5qvh642i5y6qd2dvn33n-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/_parsers/resp3.py", line 197, in _read_response
wrz 16 19:49:07 thor daphne[3167555]:     raw = await self._readline()
wrz 16 19:49:07 thor daphne[3167555]:           ^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/zxs6mb5qpbsd5qvh642i5y6qd2dvn33n-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/_parsers/base.py", line 578, in _readline
wrz 16 19:49:07 thor daphne[3167555]:     data = await self._stream.readline()
wrz 16 19:49:07 thor daphne[3167555]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/asyncio/streams.py", line 569, in readline
wrz 16 19:49:07 thor daphne[3167555]:     line = await self.readuntil(sep)
wrz 16 19:49:07 thor daphne[3167555]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/asyncio/streams.py", line 684, in readuntil
wrz 16 19:49:07 thor daphne[3167555]:     await self._wait_for_data('readuntil')
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/asyncio/streams.py", line 546, in _wait_for_data
wrz 16 19:49:07 thor daphne[3167555]:     await self._waiter
wrz 16 19:49:07 thor daphne[3167555]: asyncio.exceptions.CancelledError
wrz 16 19:49:07 thor daphne[3167555]: The above exception was the direct cause of the following exception:
wrz 16 19:49:07 thor daphne[3167555]: Traceback (most recent call last):
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/zxs6mb5qpbsd5qvh642i5y6qd2dvn33n-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/asyncio/connection.py", line 782, in read_response
wrz 16 19:49:07 thor daphne[3167555]:     async with async_timeout(read_timeout):
wrz 16 19:49:07 thor daphne[3167555]:                ~~~~~~~~~~~~~^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/asyncio/timeouts.py", line 115, in __aexit__
wrz 16 19:49:07 thor daphne[3167555]:     raise TimeoutError from exc_val
wrz 16 19:49:07 thor daphne[3167555]: TimeoutError
wrz 16 19:49:07 thor daphne[3167555]: During handling of the above exception, another exception occurred:
wrz 16 19:49:07 thor daphne[3167555]: Traceback (most recent call last):
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/jsfi9dk879z6ns6a9y0ik6gay4bn0iz5-python3.14-channels-4.3.2/lib/python3.14/site-packages/channels/routing.py", line 48, in __call__
wrz 16 19:49:07 thor daphne[3167555]:     return await application(scope, receive, send)
wrz 16 19:49:07 thor daphne[3167555]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/j2ah56xnwpqbm0qg1cs1jnqfp81x3q84-dispatcharr-0.31.0/lib/python3.14/site-packages/dispatcharr/jwt_ws_auth.py", line 47, in __call__
wrz 16 19:49:07 thor daphne[3167555]:     return await super().__call__(scope, receive, send)
wrz 16 19:49:07 thor daphne[3167555]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/jsfi9dk879z6ns6a9y0ik6gay4bn0iz5-python3.14-channels-4.3.2/lib/python3.14/site-packages/channels/middleware.py", line 24, in __call__
wrz 16 19:49:07 thor daphne[3167555]:     return await self.inner(scope, receive, send)
wrz 16 19:49:07 thor daphne[3167555]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/jsfi9dk879z6ns6a9y0ik6gay4bn0iz5-python3.14-channels-4.3.2/lib/python3.14/site-packages/channels/routing.py", line 118, in __call__
wrz 16 19:49:07 thor daphne[3167555]:     return await application(
wrz 16 19:49:07 thor daphne[3167555]:            ^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:     ...<10 lines>...
wrz 16 19:49:07 thor daphne[3167555]:     )
wrz 16 19:49:07 thor daphne[3167555]:     ^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/jsfi9dk879z6ns6a9y0ik6gay4bn0iz5-python3.14-channels-4.3.2/lib/python3.14/site-packages/channels/consumer.py", line 95, in app
wrz 16 19:49:07 thor daphne[3167555]:     return await consumer(scope, receive, send)
wrz 16 19:49:07 thor daphne[3167555]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/jsfi9dk879z6ns6a9y0ik6gay4bn0iz5-python3.14-channels-4.3.2/lib/python3.14/site-packages/channels/consumer.py", line 58, in __call__
wrz 16 19:49:07 thor daphne[3167555]:     await await_many_dispatch(
wrz 16 19:49:07 thor daphne[3167555]:         [receive, self.channel_receive], self.dispatch
wrz 16 19:49:07 thor daphne[3167555]:     )
wrz 16 19:49:07 thor daphne[3167555]:   File "/nix/store/jsfi9dk879z6ns6a9y0ik6gay4bn0iz5-python3.14-channels-4.3.2/lib/python3.14/site-packages/channels/utils.py", line 57, in await_many_dispatch
wrz 16 19:49:07 thor daphne[3167555]:     await task
wrz 16 19:49:07 thor daphne[3167555]: redis.exceptions.TimeoutError: Timeout reading from 127.0.0.1:6379
```
Redis server is running and it's stable, so that's not the issue.
However the app is working fine, even with Redis timeouts.
