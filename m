From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: meshtasticd
Date: Tue, 19 May 2026 14:11:37 +0000
Message-ID: <521952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521952
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A meshtasticd` on latest master

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329066261

### Relevant log output
```console
Using udevCheckHook
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q6l5imdwmgbv8wcka8rbgnyw91rr5zpy-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
********************************************************************************
If you like [36mPlatformIO[0m, please:
- [36mstar[0m it on GitHub > [36mhttps://github.com/platformio/platformio-core[0m
- [36mfollow[0m us on LinkedIn to stay up-to-date on the latest project news > [36mhttps://www.linkedin.com/company/platformio/[0m
- [36mtry[0m PlatformIO IDE for embedded development > [36mhttps://platformio.org/platformio-ide[0m
********************************************************************************

Processing [36m[1mnative-tft[0m (board: cross_platform; platform: 
https://github.com/meshtastic/platform-native/archive/f566d364204416cdbf298e349213f7d551f793d9.zip; framework: arduino)
[1m--------------------------------------------------------------------------------[0m
Library Manager: Installing [36mhttps://github.com/meshtastic/ArduinoThread/archive/b841b0415721f1341ea41cccfb4adccfaf951567.zip[0m
Library Manager: [31mError: Please read https://bit.ly/package-manager-ioerror[0m
[31mConnectionError: Traceback (most recent call last):
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connection.py", line 204, in _new_conn
    sock = connection.create_connection(
        (self._dns_host, self.port),
    ...<2 lines>...
        socket_options=self.socket_options,
    )
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/util/connection.py", line 60, in create_connection
    for res in socket.getaddrinfo(host, port, family, socket.SOCK_STREAM):
               ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/socket.py", line 977, in getaddrinfo
    for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
               ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno -3] Temporary failure in name resolution

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connectionpool.py", line 787, in urlopen
    response = self._make_request(
        conn,
    ...<10 lines>...
        **response_kw,
    )
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connectionpool.py", line 488, in _make_request
    raise new_e
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connectionpool.py", line 464, in _make_request
    self._validate_conn(conn)
    ~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connectionpool.py", line 1093, in _validate_conn
    conn.connect()
    ~~~~~~~~~~~~^^
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connection.py", line 759, in connect
    self.sock = sock = self._new_conn()
                       ~~~~~~~~~~~~~~^^
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connection.py", line 211, in _new_conn
    raise NameResolutionError(self.host, self, e) from e
urllib3.exceptions.NameResolutionError: HTTPSConnection(host='github.com', port=443): Failed to resolve 'github.com' ([Errno -3] Temporary failure in name resolution)

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/fc8jd38a9lyk1pn464lpl8kp258rxwsl-python3.13-requests-2.33.1/lib/python3.13/site-packages/requests/adapters.py", line 645, in send
    resp = conn.urlopen(
        method=request.method,
    ...<9 lines>...
        chunked=chunked,
    )
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/connectionpool.py", line 841, in urlopen
    retries = retries.increment(
        method, url, error=new_e, _pool=self, _stacktrace=sys.exc_info()[2]
    )
  File "/nix/store/m3b3zqvq696wzmrn0w1ddba5zyz3p4ab-python3.13-urllib3-2.6.3/lib/python3.13/site-packages/urllib3/util/retry.py", line 535, in increment
    raise MaxRetryError(_pool, url, reason) from reason  # type: ignore[arg-type]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
urllib3.exceptions.MaxRetryError: HTTPSConnectionPool(host='github.com', port=443): Max retries exceeded with url: /meshtastic/ArduinoThread/archive/b841b0415721f1341ea41cccfb4adccfaf951567.zip (Caused by NameResolutionError("HTTPSConnection(host='github.com', port=443): Failed to resolve 'github.com' ([Errno -3] Temporary failure in name resolution)"))

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/__main__.py", line 103, in main
    cli()  # pylint: disable=no-value-for-parameter
    ~~~^^
  File "/nix/store/77p6rnrhbc14aaw7iwf6d7vxl89qa9kj-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1485, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/77p6rnrhbc14aaw7iwf6d7vxl89qa9kj-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1406, in main
    rv = self.invoke(ctx)
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/cli.py", line 85, in invoke
    return super().invoke(ctx)
           ~~~~~~~~~~~~~~^^^^^
  File "/nix/store/77p6rnrhbc14aaw7iwf6d7vxl89qa9kj-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1873, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/77p6rnrhbc14aaw7iwf6d7vxl89qa9kj-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1269, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/77p6rnrhbc14aaw7iwf6d7vxl89qa9kj-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 824, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/77p6rnrhbc14aaw7iwf6d7vxl89qa9kj-python3.13-click-8.3.1/lib/python3.13/site-packages/click/decorators.py", line 34, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/run/cli.py", line 147, in cli
    process_env(
    ~~~~~~~~~~~^
        ctx,
        ^^^^
    ...<9 lines>...
        verbose,
        ^^^^^^^^
    )
    ^
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/run/cli.py", line 210, in process_env
    ).process()
      ~~~~~~~^^
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/run/processor.py", line 81, in process
    install_project_env_dependencies(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        self.name,
        ^^^^^^^^^^
    ...<3 lines>...
        },
        ^^
    )
    ^
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/commands/install.py", line 133, in install_project_env_dependencies
    _install_project_env_libraries(project_env, options),
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/commands/install.py", line 253, in _install_project_env_libraries
    env_lm.install(
    ~~~~~~~~~~~~~~^
        spec,
        ^^^^^
        skip_dependencies=options.get("skip_dependencies"),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        force=options.get("force"),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/manager/_install.py", line 47, in install
    pkg = self._install(spec, skip_dependencies=skip_dependencies, force=force)
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/manager/_install.py", line 97, in _install
    pkg = self.install_from_uri(spec.uri, spec)
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/manager/_install.py", line 189, in install_from_uri
    dl_path = self.download(uri, checksum)
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/manager/_download.py", line 88, in download
    raise exc
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/manager/_download.py", line 69, in download
    fd = FileDownloader(url)
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/package/download.py", line 33, in __init__
    self._http_response = self._http_session.get(
                          ~~~~~~~~~~~~~~~~~~~~~~^
        url,
        ^^^^
        stream=True,
        ^^^^^^^^^^^^
    )
    ^
  File "/nix/store/fc8jd38a9lyk1pn464lpl8kp258rxwsl-python3.13-requests-2.33.1/lib/python3.13/site-packages/requests/sessions.py", line 605, in get
    return self.request("GET", url, **kwargs)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hhs1fd17andkvwimlgq0ji8rirnlvr48-platformio-6.1.19/lib/python3.13/site-packages/platformio/http.py", line 64, in request
    return super().request(
           ~~~~~~~~~~~~~~~^
        method,
        ^^^^^^^
    ...<6 lines>...
        **kwargs
        ^^^^^^^^
    )
    ^
  File "/nix/store/fc8jd38a9lyk1pn464lpl8kp258rxwsl-python3.13-requests-2.33.1/lib/python3.13/site-packages/requests/sessions.py", line 592, in request
    resp = self.send(prep, **send_kwargs)
  File "/nix/store/fc8jd38a9lyk1pn464lpl8kp258rxwsl-python3.13-requests-2.33.1/lib/python3.13/site-packages/requests/sessions.py", line 706, in send
    r = adapter.send(request, **kwargs)
  File "/nix/store/fc8jd38a9lyk1pn464lpl8kp258rxwsl-python3.13-requests-2.33.1/lib/python3.13/site-packages/requests/adapters.py", line 678, in send
    raise ConnectionError(e, request=request)
requests.exceptions.ConnectionError: HTTPSConnectionPool(host='github.com', port=443): Max retries exceeded with url: /meshtastic/ArduinoThread/archive/b841b0415721f1341ea41cccfb4adccfaf951567.zip (Caused by NameResolutionError("HTTPSConnection(host='github.com', port=443): Failed to resolve 'github.com' ([Errno -3] Temporary failure in name resolution)"))

============================================================

An unexpected error occurred. Further steps:

* Verify that you have the latest version of PlatformIO using
  `python -m pip install -U platformio` command

* Try to find answer in FAQ Troubleshooting section
  https://docs.platformio.org/page/faq/index.html

* Report this problem to the developers
  https://github.com/platformio/platformio-core/issues

============================================================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69-hardened1, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@drupol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/521952
