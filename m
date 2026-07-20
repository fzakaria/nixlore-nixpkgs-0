From: "oati" <oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pass-secret-service: fails to launch
Date: Mon, 20 Jul 2026 19:26:44 +0000
Message-ID: <543954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543954
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`pass-secret-service` fails to start now that `python3` defaults to 3.14. Upstream relies on deprecated behavior that was dropped with 3.14.

### Steps to reproduce

Simply run the package: `nix run nixpkgs#pass-secret-service`

### Expected behaviour

The program should start without errors.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  ...
Traceback (most recent call last):
  File "/nix/store/b7bnbqv70r8zgjdginilapzfzgyr54bx-pass-secret-service-0-unstable-2023-12-16/bin/.pass_secret_service-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/zvg9zh2x2agaybynbiz514lwbsia3f3p-python3.14-click-8.3.3/lib/python3.14/site-packages/click/core.py", line 1514, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/zvg9zh2x2agaybynbiz514lwbsia3f3p-python3.14-click-8.3.3/lib/python3.14/site-packages/click/core.py", line 1435, in main
    rv = self.invoke(ctx)
  File "/nix/store/zvg9zh2x2agaybynbiz514lwbsia3f3p-python3.14-click-8.3.3/lib/python3.14/site-packages/click/core.py", line 1298, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zvg9zh2x2agaybynbiz514lwbsia3f3p-python3.14-click-8.3.3/lib/python3.14/site-packages/click/core.py", line 853, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/b7bnbqv70r8zgjdginilapzfzgyr54bx-pass-secret-service-0-unstable-2023-12-16/lib/python3.14/site-packages/pass_secret_service/pass_secret_service.py", line 56, in main
    _main(path, verbose)
    ~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/b7bnbqv70r8zgjdginilapzfzgyr54bx-pass-secret-service-0-unstable-2023-12-16/lib/python3.14/site-packages/pass_secret_service/pass_secret_service.py", line 37, in _main
    mainloop = asyncio.get_event_loop()
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/asyncio/events.py", line 718, in get_event_loop
    raise RuntimeError('There is no current event loop in thread %r.'
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread 'MainThread'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260718.61b7c44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.7) 2.34.8`
 - nixpkgs: `/nix/store/d1qrs4cfnhmkhkripp32pyn64c8ldjzq-source`

### Notify maintainers

@jluttine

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543954
