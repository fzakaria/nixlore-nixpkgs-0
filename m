From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant-cli: 1.0.0 is incompatible with python 3.14
Date: Sun, 06 Dec 2026 14:01:25 +0000
Message-ID: <598321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598321
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

I run into home-assistant-ecosystem/home-assistant-cli#433 when using homeassistant-cli

### Steps to reproduce

Run any command other than info

### Minimal reproducer

```nix

```

### Expected behaviour

Command runs

### Screenshots

_No response_

### Relevant log output

```console
There is no current event loop in thread 'MainThread'.
Traceback (most recent call last):
  File "/nix/store/p3c2gfk91iqvaqyq1s1mvd5r0lnzsyx1-homeassistant-cli-1.0.0/lib/python3.14/site-packages/homeassistant_cli/cli.py", line 41, in run
    result = cli.main(standalone_mode=False)
  File "/nix/store/cmih4v5hx92hzm4kk5anmn4vafh93v93-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 1560, in main
    rv = self.invoke(ctx)
  File "/nix/store/cmih4v5hx92hzm4kk5anmn4vafh93v93-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 2054, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/cmih4v5hx92hzm4kk5anmn4vafh93v93-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 2054, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/cmih4v5hx92hzm4kk5anmn4vafh93v93-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 1414, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cmih4v5hx92hzm4kk5anmn4vafh93v93-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 911, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/cmih4v5hx92hzm4kk5anmn4vafh93v93-python3.14-click-8.5.1/lib/python3.14/site-packages/click/decorators.py", line 93, in new_func
    return ctx.invoke(f, obj, *args, **kwargs)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cmih4v5hx92hzm4kk5anmn4vafh93v93-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 911, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/p3c2gfk91iqvaqyq1s1mvd5r0lnzsyx1-homeassistant-cli-1.0.0/lib/python3.14/site-packages/homeassistant_cli/plugins/entity.py", line 32, in listcmd
    areas = api.get_areas(ctx)
  File "/nix/store/p3c2gfk91iqvaqyq1s1mvd5r0lnzsyx1-homeassistant-cli-1.0.0/lib/python3.14/site-packages/homeassistant_cli/remote.py", line 213, in get_areas
    areas = cast(dict, wsapi(ctx, frame))["result"]  # type: List[Dict[str, Any]]
                       ~~~~~^^^^^^^^^^^^
  File "/nix/store/p3c2gfk91iqvaqyq1s1mvd5r0lnzsyx1-homeassistant-cli-1.0.0/lib/python3.14/site-packages/homeassistant_cli/remote.py", line 152, in wsapi
    loop = asyncio.get_event_loop()
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/asyncio/events.py", line 718, in get_event_loop
    raise RuntimeError('There is no current event loop in thread %r.'
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread 'MainThread'.
```

### Additional context

There seems to be no fix released but fix is merged into tot. Package either needs to be moved to 3.13 or include patch for fix

home-assistant-ecosystem/home-assistant-cli#457
home-assistant-ecosystem/home-assistant-cli#475

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 27.05 (Axolotl), 27.05.20261201.478c831`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/store/zf7wvqrsjjlkzc4xxmbf14g315mnsbc4-source`


### Notify maintainers

@dotlambda @mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598321
