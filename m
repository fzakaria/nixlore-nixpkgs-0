From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wyoming-faster-whisper: fails to start do to no usable temp dir
Date: Tue, 19 Aug 2025 08:40:32 +0000
Message-ID: <434939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434939
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Services fails to start with `FileNotFoundError: [Errno 2] No usable temporary directory found in ['/tmp', '/var/tmp', '/usr/tmp', '/']`

### Steps to reproduce
```nix
    services.wyoming = {
      faster-whisper.servers."home-assistant" = {
        enable = true;
        model = "turbo";
        language = "de";
        uri = "tcp://0.0.0.0:10300";
      };
};
```
### Expected behaviour

Service starts

### Screenshots

_No response_

### Relevant log output
```console
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]: ERROR:asyncio:Unhandled exception in client_connected_cb
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]: transport: <_SelectorSocketTransport fd=13 read=polling write=<idle, bufsize=0>>
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]: Traceback (most recent call last):
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/yk7qc18mgk7zqkd0wp48gajxrjggz7d9-python3.13-wyoming-1.7.2/lib/python3.13/site-packages/wyoming/server.py", line 96, in _handler_callback
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     handler = handler_factory(reader, writer)
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/6z8d85gs50s8a0lnlcba3sap1wxrxn35-wyoming-faster-whisper-2.5.0/lib/python3.13/site-packages/wyoming_faster_whisper/handler.py", line 41, in __init__
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     self._wav_dir = tempfile.TemporaryDirectory()
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/tempfile.py", line 886, in __init__
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     self.name = mkdtemp(suffix, prefix, dir)
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:                 ~~~~~~~^^^^^^^^^^^^^^^^^^^^^
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/tempfile.py", line 373, in mkdtemp
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:                                        ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/tempfile.py", line 126, in _sanitize_params
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     dir = gettempdir()
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/tempfile.py", line 315, in gettempdir
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     return _os.fsdecode(_gettempdir())
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:                         ~~~~~~~~~~~^^
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/tempfile.py", line 308, in _gettempdir
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     tempdir = _get_default_tempdir()
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:   File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/tempfile.py", line 223, in _get_default_tempdir
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:     raise FileNotFoundError(_errno.ENOENT,
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:                             "No usable temporary directory found in %s" %
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]:                             dirlist)
Aug 19 08:28:34 vetinari wyoming-faster-whisper[136476]: FileNotFoundError: [Errno 2] No usable temporary directory found in ['/tmp', '/var/tmp', '/usr/tmp', '/']
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.10, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434939
