From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: duckduck search does not work
Date: Tue, 12 Aug 2025 18:13:06 +0000
Message-ID: <433156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433156
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm using open-webui from 25.05, which works great, except for search.
At some point it started failing.  Logs reveal this:
```
Aug 12 14:04:22 argon open-webui[269899]: 2025-08-12 14:04:22.734 | ERROR    | open_webui.routers.retrieval:process_web_search:1635 - https://lite.duckduckgo.com/lite/ 202 Ratelimit - {}
```
and I was able to find the bug on the open-webui tracker:
https://github.com/open-webui/open-webui/discussions/6624

The issue, from what I can tell could be resolved in NixOS 25.05 if the duckduckgo python package was updated.

### Steps to reproduce

- install open-webui
- connect to localhost:8080
- enable search in Admin>Settings>WebSearch, select duckduckgo
- monitor logs with journalctl
- start a new chat with a search request

### Expected behaviour

search should complete

### Screenshots

_No response_

### Relevant log output
```console
Aug 12 14:04:22 argon open-webui[269899]: 2025-08-12 14:04:22.733 | INFO     | duckduckgo_search.duckduckgo_search:_text_lite:301 - response: https://lite.duckduckgo.com/lite/ 202 - {}
Aug 12 14:04:22 argon open-webui[269899]: 2025-08-12 14:04:22.734 | INFO     | duckduckgo_search.duckduckgo_search:text:208 - Error to search using lite backend: https://lite.duckduckgo.com/lite/ 202 Ratelimit - {}
Aug 12 14:04:22 argon open-webui[269899]: 2025-08-12 14:04:22.734 | ERROR    | open_webui.routers.retrieval:process_web_search:1635 - https://lite.duckduckgo.com/lite/ 202 Ratelimit - {}
Aug 12 14:04:22 argon open-webui[269899]: Traceback (most recent call last):
Aug 12 14:04:22 argon open-webui[269899]:   File "/nix/store/hb5vbadd69pm9cg9qsbix3d94bvbni35-open-webui-0.6.9/bin/.open-webui-wrapped", line 9, in <module>
Aug 12 14:04:22 argon open-webui[269899]:     sys.exit(app())
Aug 12 14:04:22 argon open-webui[269899]:     │   │    └ <typer.main.Typer object at 0x7f86cd1814c0>
Aug 12 14:04:22 argon open-webui[269899]:     │   └ <built-in function exit>
Aug 12 14:04:22 argon open-webui[269899]:     └ <module 'sys' (built-in)>
Aug 12 14:04:22 argon open-webui[269899]:   File "/nix/store/1a3xsgfy39zh1r5jk4d9fxmbp3rv614f-python3.12-typer-0.15.2/lib/python3.12/site-packages/typer/main.py", line 322, in __call__
Aug 12 14:04:22 argon open-webui[269899]:     return get_command(self)(*args, **kwargs)
Aug 12 14:04:22 argon open-webui[269899]:            │           │      │       └ {}
Aug 12 14:04:22 argon open-webui[269899]:            │           │      └ ()
Aug 12 14:04:22 argon open-webui[269899]:            │           └ <typer.main.Typer object at 0x7f86cd1814c0>
Aug 12 14:04:22 argon open-webui[269899]:            └ <function get_command at 0x7f86cc4cc0e0>
Aug 12 14:04:22 argon open-webui[269899]:   File "/nix/store/dnr3w85dbz3wq2znsvx59cf0wdwp6239-python3.12-click-8.1.8/lib/python3.12/site-packages/click/core.py", line 1161, in __call__
Aug 12 14:04:22 argon open-webui[269899]:     return self.main(*args, **kwargs)
Aug 12 14:04:22 argon open-webui[269899]:            │    │     │       └ {}
Aug 12 14:04:22 argon open-webui[269899]:            │    │     └ ()
Aug 12 14:04:22 argon open-webui[269899]:            │    └ <function TyperGroup.main at 0x7f86cc4b2520>
Aug 12 14:04:22 argon open-webui[269899]:            └ <TyperGroup >
Aug 12 14:04:22 argon open-webui[269899]:   File "/nix/store/1a3xsgfy39zh1r5jk4d9fxmbp3rv614f-python3.12-typer-0.15.2/lib/python3.12/site-packages/typer/core.py", line 740, in main
Aug 12 14:04:22 argon open-webui[269899]:     return _main(
Aug 12 14:04:22 argon open-webui[269899]:            └ <function _main at 0x7f86cc4b16c0>
Aug 12 14:04:22 argon open-webui[269899]:   File "/nix/store/1a3xsgfy39zh1r5jk4d9fxmbp3rv614f-python3.12-typer-0.15.2/lib/python3.12/site-packages/typer/core.py", line 195, in _main
Aug 12 14:04:22 argon open-webui[269899]:     rv = self.invoke(ctx)
Aug 12 14:04:22 argon open-webui[269899]:          │    │      └ <click.core.Context object at 0x7f86cd1531a0>
Aug 12 14:04:22 argon open-webui[269899]:          │    └ <function MultiCommand.invoke at 0x7f86ccc50220>
Aug 12 14:04:22 argon open-webui[269899]:          └ <TyperGroup >
Aug 12 14:04:22 argon open-webui[269899]:   File "/nix/store/dnr3w85dbz3wq2znsvx59cf0wdwp6239-python3.12-click-8.1.8/lib/python3.12/site-packages/click/core.py", line 1697, in invoke
Aug 12 14:04:22 argon open-webui[269899]:     return _process_result(sub_ctx.command.invoke(sub_ctx))
Aug 12 14:04:22 argon open-webui[269899]:            │               │       │       │      └ <click.core.Context object at 0x7f86cd1eba40>
Aug 12 14:04:22 argon open-webui[269899]:            │               │       │       └ <function Command.invoke at 0x7f86ccc4bba0>
Aug 12 14:04:22 argon open-webui[269899]:            │               │       └ <TyperCommand serve>
Aug 12 14:04:22 argon open-webui[269899]:            │               └ <click.core.Context object at 0x7f86cd1eba40>
Aug 12 14:04:22 argon open-webui[269899]:            └ <function MultiCommand.invoke.<locals>._process_result at 0x7f86cba7a020>
Aug 12 14:04:22 argon open-webui[269899]:   File "/nix/store/dnr3w85dbz3wq2znsvx59cf0wdwp6239-python3.12-click-8.1.8/lib/python3.12/site-packages/click/core.py", line 1443, in invoke
Aug 12 14:04:22 argon open-webui[269899]:     return ctx.invoke(self.callback, **ctx.params)
Aug 12 14:04:22 argon open-webui[269899]:            │   │      │    │           │   └ {'host': '127.0.0.1', 'port': 8080}
Aug 12 14:04:22 argon open-webui[269899]:            │   │      │    │           └ <click.core.Context object at 0x7f86cd1eba40>
Aug 12 14:04:22 argon open-webui[269899]:            │   │      │    └ <function serve at 0x7f86cba79ee0>
Aug 12 14:04:22 argon open-webui[269899]:            │   │      └ <TyperCommand serve>
Aug 12 14:04:22 argon open-webui[269899]:            │   └ <function Context.invoke at 0x7f86ccc4a520>
Aug 12 14:04:22 argon open-webui[269899]:            └ <click.core.Context object at 0x7f86cd1eba40
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.9, NixOS, 25.05 (Warbler), 25.05.20250811.ddae11e`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/jc20fn62lhbsjmhji3pjji3dq7n73m3k-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433156
