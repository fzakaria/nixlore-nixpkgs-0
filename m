From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glitchtip: missing DuckDB httpfs extension
Date: Mon, 06 Jul 2026 08:55:01 +0000
Message-ID: <538911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538911
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

GlitchTip with DuckDB S3 storage does not work properly because of the missing extension. There does not seem to be a way to install DuckDB extensions using the nix package, see https://github.com/NixOS/nixpkgs/issues/370630

### Steps to reproduce

1. Setup glitchtip to use DuckDB with S3 storage backend:
```nix
services.glitchtip = {
  enable = true;
  nginx = {
    createLocally = true;
    domain = "foo.example";
  };
  settings = {
    GRANIAN_PORT = 1234;
    I_PAID_FOR_GLITCHTIP = "true";
    SECURE_HSTS_SECONDS = "31536000";
    SECURE_HSTS_PRELOAD = "true";
    GLITCHTIP_ENABLE_DUCKDB = "true";
    DEFAULT_FILE_STORAGE = "storages.backends.s3boto3.S3Boto3Storage";
    AWS_ACCESS_KEY_ID = "secret";
    AWS_SECRET_ACCESS_KEY = "secret";
    AWS_STORAGE_BUCKET_NAME = "foo";
    AWS_S3_ENDPOINT_URL = "https://bar.example";
  };
};
```
2. Send some performance monitoring data
3. Open a transaction in the "Performance" view:
https://github.com/user-attachments/assets/9ade2332-26d6-4a9d-a0e7-396f4615fe92

After a few seconds of load time the page will be empty (see sereenshot) and you can find the error in the journal.

### Expected behaviour

The span data loads correctly, it should look like this:

https://github.com/user-attachments/assets/14355145-b1bb-47e1-bcf2-fa05326a7478

### Screenshots

_No response_

### Relevant log output
```console
Internal Server Error: /api/0/organizations/test/transaction-groups/63/spans/
Traceback (most recent call last):
  File "/nix/store/w6q0na05nr54hw5gzsc63vmpvpqqnbb3-python3.14-asgiref-3.11.0/lib/python3.14/site-packages/asgiref/sync.py", line 555, in thread_handler
    raise exc_info[1]
  File "/nix/store/kh0qzakz1vphy9dxvvpqwarpj06lkm5i-python3.14-django-6.0.6/lib/python3.14/site-packages/django/core/handlers/exception.py", line 42, in inner
    response = await get_response(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/w6q0na05nr54hw5gzsc63vmpvpqqnbb3-python3.14-asgiref-3.11.0/lib/python3.14/site-packages/asgiref/sync.py", line 555, in thread_handler
    raise exc_info[1]
  File "/nix/store/kh0qzakz1vphy9dxvvpqwarpj06lkm5i-python3.14-django-6.0.6/lib/python3.14/site-packages/django/core/handlers/base.py", line 254, in _get_response_async
    response = await wrapped_callback(
               ^^^^^^^^^^^^^^^^^^^^^^^
        request, *callback_args, **callback_kwargs
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/gi3wwqbb0gbivbmv7gcmyvy32f1a8xsm-python3.14-django-ninja-1.6.2/lib/python3.14/site-packages/ninja/operation.py", line 649, in async_view_wrapper
    return await self._async_view(request, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gi3wwqbb0gbivbmv7gcmyvy32f1a8xsm-python3.14-django-ninja-1.6.2/lib/python3.14/site-packages/ninja/operation.py", line 682, in _async_view
    return await cast(AsyncOperation, operation).run(request, *a, **kw)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gi3wwqbb0gbivbmv7gcmyvy32f1a8xsm-python3.14-django-ninja-1.6.2/lib/python3.14/site-packages/ninja/operation.py", line 496, in run
    return self.api.on_exception(request, e)
           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File "/nix/store/gi3wwqbb0gbivbmv7gcmyvy32f1a8xsm-python3.14-django-ninja-1.6.2/lib/python3.14/site-packages/ninja/main.py", line 617, in on_exception
    return handler(request, exc)
  File "/nix/store/gi3wwqbb0gbivbmv7gcmyvy32f1a8xsm-python3.14-django-ninja-1.6.2/lib/python3.14/site-packages/ninja/errors.py", line 129, in _default_exception
    raise exc  # let django deal with it
    ^^^^^^^^^
  File "/nix/store/gi3wwqbb0gbivbmv7gcmyvy32f1a8xsm-python3.14-django-ninja-1.6.2/lib/python3.14/site-packages/ninja/operation.py", line 493, in run
    result = await self.view_func(request, **values)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/njis12flz3gany0xja7jlyxixclg3mzw-glitchtip-6.2.0/lib/glitchtip/glitchtip/api/permissions.py", line 24, in decorated_function
    return await f(request, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/njis12flz3gany0xja7jlyxixclg3mzw-glitchtip-6.2.0/lib/glitchtip/apps/performance/api.py", line 155, in list_transaction_spans
    return await sync_to_async(query_span_groups_for_transaction)(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<4 lines>...
    )
    ^
  File "/nix/store/w6q0na05nr54hw5gzsc63vmpvpqqnbb3-python3.14-asgiref-3.11.0/lib/python3.14/site-packages/asgiref/sync.py", line 504, in __call__
    ret = await asyncio.shield(exec_coro)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/python3.14/concurrent/futures/thread.py", line 86, in run
    result = ctx.run(self.task)
  File "/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/python3.14/concurrent/futures/thread.py", line 73, in run
    return fn(*args, **kwargs)
  File "/nix/store/w6q0na05nr54hw5gzsc63vmpvpqqnbb3-python3.14-asgiref-3.11.0/lib/python3.14/site-packages/asgiref/sync.py", line 559, in thread_handler
    return func(*args, **kwargs)
  File "/nix/store/njis12flz3gany0xja7jlyxixclg3mzw-glitchtip-6.2.0/lib/glitchtip/apps/performance/cold_storage.py", line 165, in query_span_groups_for_transaction
    rows = _execute_resilient_query(storage, duckdb_paths, sql_builder, params)
  File "/nix/store/njis12flz3gany0xja7jlyxixclg3mzw-glitchtip-6.2.0/lib/glitchtip/apps/performance/cold_storage.py", line 60, in _execute_resilient_query
    duck_conn = get_duckdb_read_connection(storage)
  File "/nix/store/njis12flz3gany0xja7jlyxixclg3mzw-glitchtip-6.2.0/lib/glitchtip/glitchtip/cold_storage.py", line 250, in get_duckdb_read_connection
    conn = _create_duckdb_connection(storage)
  File "/nix/store/njis12flz3gany0xja7jlyxixclg3mzw-glitchtip-6.2.0/lib/glitchtip/glitchtip/cold_storage.py", line 387, in _create_duckdb_connection
    conn.load_extension("httpfs")
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
_duckdb.IOException: IO Error: Extension "/var/empty/.duckdb/extensions/v1.5.2/linux_amd64/httpfs.duckdb_extension" not found.
Extension "httpfs" is an existing extension.
Install it first using "INSTALL httpfs".
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.1) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@Defelo @felbinger

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538911
