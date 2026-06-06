From: "ActuallyRuben" <ActuallyRuben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-matter-server: OTA update fails due to `chip-ota-provider-app` dependency missing from path
Date: Sat, 06 Jun 2026 11:38:34 +0000
Message-ID: <528763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528763
X-GitHub-Login: ActuallyRuben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When attempting to OTA update a matter device through Home Assistant, the update immediately fails with the error in the screenshot below.  The matter-server service produces a stack trace indicates the `python-matter-server` package is trying to execute the command `chip-ota-provider-app`, but the command is missing from the path. I think this is a missing dependency.

### Steps to reproduce

1. Set up Home Asssistant and the matter-server service
2. Connect a matter device that has an OTA update available
3. Run the update through Home Assistant's interface
4. The update immediately fails with the error shown below

### Expected behaviour

I expect no errors, and the update to proceed without issues.

### Screenshots

https://github.com/user-attachments/assets/c73d1c4c-8565-411e-9725-0e2225d2a781

### Relevant log output
```console
Jun 06 13:16:24 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:24.832 (MainThread) INFO [matter_server.server.device_controller] <Node:2> Update to software version 16908288
Jun 06 13:16:24 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:24.938 (MainThread) INFO [matter_server.server.device_controller] <Node:2> Software update found: 1.2.0 (16908288) from UpdateSource.MAIN_NET_DCL, current 1.1.0 (16842752)).
Jun 06 13:16:24 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:24.939 (MainThread) INFO [matter_server.server.device_controller] <Node:2> Downloading update from 'https://ota.matter.ikea.com/files/4476_36869_16908288_e9301d36-dcba-4d60-bf77-cef3697b3f1a.ota'
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:25.094 (MainThread) INFO [matter_server.server.ota.provider] Update file '4476_36869_16908288_e9301d36-dcba-4d60-bf77-cef3697b3f1a.ota' downloaded to '/var/cache/matter-server/updates/2'
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:25.095 (MainThread) INFO [matter_server.server.device_controller] <Node:2> Starting update using OTA Provider.
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:25.096 (MainThread) INFO [matter_server.server.ota.provider] Starting OTA Provider
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:25.097 (MainThread) INFO [matter_server.server.ota.provider] Cleaning up OTA provider
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:25.097 (MainThread) ERROR [matter_server.server] Error doing task: Task exception was never retrieved
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]: Traceback (most recent call last):
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/7lw8ilvk8xd29xklmg1n3jr79aamrcph-python3.13-python-matter-server-8.1.2/lib/python3.13/site-packages/matter_server/server/client_handler.py", line 213, in _run_handler
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     raise err
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/7lw8ilvk8xd29xklmg1n3jr79aamrcph-python3.13-python-matter-server-8.1.2/lib/python3.13/site-packages/matter_server/server/client_handler.py", line 196, in _run_handler
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     result = await result
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:              ^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/7lw8ilvk8xd29xklmg1n3jr79aamrcph-python3.13-python-matter-server-8.1.2/lib/python3.13/site-packages/matter_server/server/device_controller.py", line 1104, in update_node
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     await ota_provider.start_update(
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     ...<2 lines>...
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     )
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/7lw8ilvk8xd29xklmg1n3jr79aamrcph-python3.13-python-matter-server-8.1.2/lib/python3.13/site-packages/matter_server/server/ota/provider.py", line 194, in start_update
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     self._ota_provider_proc = await asyncio.create_subprocess_exec(
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         *ota_provider_cmd, stdout=log_file, stderr=log_file
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     )
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     ^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/subprocess.py", line 224, in create_subprocess_exec
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     transport, protocol = await loop.subprocess_exec(
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     ...<3 lines>...
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         stderr=stderr, **kwds)
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         ^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/base_events.py", line 1813, in subprocess_exec
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     transport = await self._make_subprocess_transport(
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         protocol, popen_args, False, stdin, stdout, stderr,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         bufsize, **kwargs)
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         ^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/unix_events.py", line 213, in _make_subprocess_transport
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     transp = _UnixSubprocessTransport(self, protocol, args, shell,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                                     stdin, stdout, stderr, bufsize,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                                     waiter=waiter, extra=extra,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                                     **kwargs)
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/base_subprocess.py", line 40, in __init__
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     self._start(args=args, shell=shell, stdin=stdin, stdout=stdout,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                 stderr=stderr, bufsize=bufsize, **kwargs)
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/unix_events.py", line 855, in _start
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     self._proc = subprocess.Popen(
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                  ~~~~~~~~~~~~~~~~^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         args, shell=shell, stdin=stdin, stdout=stdout, stderr=stderr,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         universal_newlines=False, bufsize=bufsize, **kwargs)
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1039, in __init__
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     self._execute_child(args, executable, preexec_fn, close_fds,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                         pass_fds, cwd, env,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                         ^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     ...<5 lines>...
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                         gid, gids, uid, umask,
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                         ^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                         start_new_session, process_group)
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:   File "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py", line 1991, in _execute_child
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]:     raise child_exception_type(errno_num, err_msg, err_filename)
Jun 06 13:16:25 <REDACTED> matter-server-start[1553]: FileNotFoundError: [Errno 2] No such file or directory: 'chip-ota-provider-app'
Jun 06 13:16:35 <REDACTED> matter-server-start[1553]: 2026-06-06 11:16:35.216 (MainThread) INFO [matter_server.server.device_controller] <Node:2> Software update found: 1.2.0 (16908288) from UpdateSource.MAIN_NET_DCL, current 1.1.0 (16842752)).
```
### Additional context

Related issue: #255774
Related discussion on discourse: https://discourse.nixos.org/t/compiling-the-matter-sdk-on-nixos/47742

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528763
