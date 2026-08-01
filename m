From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: paperless-manage fails with permission denied
Date: Sat, 01 Aug 2026 17:10:07 +0000
Message-ID: <548134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548134
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Due to my (albeit slightly unorthodox) setup with Kanidm/PAM, `paperless-manage document_renamer` fails with `permission denied` when the paperless user is not a member of the `redis-paperless` group

### Steps to reproduce

When
```nix
services.paperless.user = "someuser";
```
And `someuser` is not a member of the `redis-paperless` group, run:
`paperless-manage document_renamer`

### Expected behaviour

`document_renamer` executes correctly

### Screenshots

_No response_

### Relevant log output
```console
[root@host:~]# paperless-manage document_renamer
⠙ Renaming... ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   0/181 0:00:00 -:--:--
Traceback (most recent call last):
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/connection.py", line 1034, in connect_check_health
    sock = self._connect()
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/connection.py", line 2203, in _connect
    sock.connect(self.path)
    ~~~~~~~~~~~~^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/sq3igfxw3y99fs1j05lnb4sskr6cqhmy-paperless-ngx-3.0.4/lib/paperless-ngx/src/manage.py", line 10, in <module>
    execute_from_command_line(sys.argv)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/hfvysljw8cz8gqak46036x9hjvzycvhd-python3.14-django-5.2.16/lib/python3.14/site-packages/django/core/management/__init__.py", line 442, in execute_from_command_line
    utility.execute()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/hfvysljw8cz8gqak46036x9hjvzycvhd-python3.14-django-5.2.16/lib/python3.14/site-packages/django/core/management/__init__.py", line 436, in execute
    self.fetch_command(subcommand).run_from_argv(self.argv)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/hfvysljw8cz8gqak46036x9hjvzycvhd-python3.14-django-5.2.16/lib/python3.14/site-packages/django/core/management/base.py", line 420, in run_from_argv
    self.execute(*args, **cmd_options)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/sq3igfxw3y99fs1j05lnb4sskr6cqhmy-paperless-ngx-3.0.4/lib/paperless-ngx/src/documents/management/commands/base.py", line 239, in execute
    return super().execute(*args, **options)
           ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/9gy3s1nh3w1flcxcg88a1v69y1zv26zb-python3.14-django-rich-2.2.0/lib/python3.14/site-packages/django_rich/management/__init__.py", line 34, in execute
    return super().execute(*args, **options)
           ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/hfvysljw8cz8gqak46036x9hjvzycvhd-python3.14-django-5.2.16/lib/python3.14/site-packages/django/core/management/base.py", line 464, in execute
    output = self.handle(*args, **options)
  File "/nix/store/sq3igfxw3y99fs1j05lnb4sskr6cqhmy-paperless-ngx-3.0.4/lib/paperless-ngx/src/documents/management/commands/document_renamer.py", line 15, in handle
    post_save.send(Document, instance=document, created=False)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hfvysljw8cz8gqak46036x9hjvzycvhd-python3.14-django-5.2.16/lib/python3.14/site-packages/django/dispatch/dispatcher.py", line 189, in send
    response = receiver(signal=self, sender=sender, **named)
  File "/nix/store/sq3igfxw3y99fs1j05lnb4sskr6cqhmy-paperless-ngx-3.0.4/lib/paperless-ngx/src/documents/signals/handlers.py", line 746, in update_llm_suggestions_cache
    invalidate_llm_suggestions_cache(instance.pk)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/sq3igfxw3y99fs1j05lnb4sskr6cqhmy-paperless-ngx-3.0.4/lib/paperless-ngx/src/documents/caching.py", line 243, in invalidate_llm_suggestions_cache
    data: SuggestionCacheData = cache.get(doc_key)
                                ~~~~~~~~~^^^^^^^^^
  File "/nix/store/hfvysljw8cz8gqak46036x9hjvzycvhd-python3.14-django-5.2.16/lib/python3.14/site-packages/django/core/cache/backends/redis.py", line 188, in get
    return self._cache.get(key, default)
           ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/hfvysljw8cz8gqak46036x9hjvzycvhd-python3.14-django-5.2.16/lib/python3.14/site-packages/django/core/cache/backends/redis.py", line 100, in get
    value = client.get(key)
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/commands/core.py", line 3194, in get
    return self.execute_command("GET", name, keys=[name])
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/client.py", line 798, in execute_command
    return self._execute_command(*args, **options)
           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/client.py", line 804, in _execute_command
    conn = self.connection or pool.get_connection()
                              ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/utils.py", line 258, in wrapper
    return func(*args, **kwargs)
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/connection.py", line 3163, in get_connection
    connection.connect()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/connection.py", line 1007, in connect
    self.retry.call_with_retry(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^
        lambda: self.connect_check_health(
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<2 lines>...
        lambda error: self.disconnect(error),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/retry.py", line 132, in call_with_retry
    raise error
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/retry.py", line 120, in call_with_retry
    return do()
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/connection.py", line 1008, in <lambda>
    lambda: self.connect_check_health(
            ~~~~~~~~~~~~~~~~~~~~~~~~~^
        check_health=True, retry_socket_connect=False
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ),
    ^
  File "/nix/store/f3rk729zc6c62rbpwn2i2lfq7h7dqcwk-python3.14-redis-8.0.1/lib/python3.14/site-packages/redis/connection.py", line 1056, in connect_check_health
    raise e
redis.exceptions.ConnectionError: Error 13 connecting to /run/redis-paperless/redis.sock. Permission denied.
```
### Additional context

This is almost identical to https://github.com/NixOS/nixpkgs/issues/457512. To always ensure ownership of the group, one can use:
```nix
sudo -u "someuser" -g "redis-paperless"
```
instead. I'm not sure what the security implications of this would be.

While looking at the NixOS module, I also found this:
https://github.com/NixOS/nixpkgs/blob/32d4c4165ebfb1c5873059a459262b5b858489e8/nixos/modules/services/misc/paperless.nix#L124
It appears that this should be `redisServer.group`, I believe `.user` works because primary group of a user is almost always the same as their username.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40, NixOS, 26.11 (Zokor), 26.11.20260730.1559d3d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source`

### Notify maintainers

@leona-ya @SuperSandro2000 @Atemu @erikarvstedt @ctheune

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548134
