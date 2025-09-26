From: "henrispriet" <henrispriet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zotify: package is outdated and does not work
Date: Fri, 26 Sep 2025 15:55:56 +0000
Message-ID: <446383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446383
X-GitHub-Login: henrispriet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Using the basic command to try to download a playlist does not work
```bash
$ zotify <playlist url>
Traceback (most recent call last):
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/bin/.zotify-wrapped", line 6, in <module>
    from zotify.__main__ import main
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/lib/python3.13/site-packages/zotify/__main__.py", line 10, in <module>
    from zotify.app import client
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/lib/python3.13/site-packages/zotify/app.py", line 1, in <module>
    from librespot.audio.decoders import AudioQuality
  File "/nix/store/psj9vpbgqlxdywqqyrlh2a2i2qs1hd6y-python3.13-librespot-0.0.9/lib/python3.13/site-packages/librespot/__init__.py", line 3, in <module>
    from librespot.proto.Keyexchange_pb2 import BuildInfo, Platform, Product, ProductFlags
  File "/nix/store/psj9vpbgqlxdywqqyrlh2a2i2qs1hd6y-python3.13-librespot-0.0.9/lib/python3.13/site-packages/librespot/proto/Keyexchange_pb2.py", line 31, in <module>
    _descriptor.EnumValueDescriptor(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        name='PRODUCT_CLIENT',
        ^^^^^^^^^^^^^^^^^^^^^^
    ...<3 lines>...
        type=None,
        ^^^^^^^^^^
        create_key=_descriptor._internal_create_key),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kmqv3bkw4y59571r6bqsgwwpivvxqcsx-python3.13-protobuf-6.31.1/lib/python3.13/site-packages/google/protobuf/descriptor.py", line 933, in __new__
    _message.Message._CheckCalledFromGeneratedFile()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
TypeError: Descriptors cannot be created directly.
If this call came from a _pb2.py file, your generated code is out of date and must be regenerated with protoc >= 3.19.0.
If you cannot immediately regenerate your protos, some other possible workarounds are:
 1. Downgrade the protobuf package to 3.20.x or lower.
 2. Set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python (but this will use pure-Python parsing and will be much slower).

More information: https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
```
`protobuf3` is not in nixpkgs. This is probably because it is outdated, since protobuf 4, 5 and 6 _are_ in nixpkgs. When trying with `PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python` as also suggested, `zotify` fails to connect.
```bash
$ PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python zotify https://open.spotify.com/playlist/7GufbDfeSNG6tzjKKeV51j?si=b722c13ba3b34f03
Username: <username>
Password: <password>
Traceback (most recent call last):
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/bin/.zotify-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/lib/python3.13/site-packages/zotify/__main__.py", line 64, in main
    args.func(args)
    ~~~~~~~~~^^^^^^
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/lib/python3.13/site-packages/zotify/app.py", line 21, in client
    Zotify(args)
    ~~~~~~^^^^^^
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/lib/python3.13/site-packages/zotify/zotify.py", line 21, in __init__
    Zotify.login(args)
    ~~~~~~~~~~~~^^^^^^
  File "/nix/store/vy025r2w9spkjmwjmnmv4lxfmrdrryma-zotify-0.6.13/lib/python3.13/site-packages/zotify/zotify.py", line 46, in login
    cls.SESSION = Session.Builder(conf).user_pass(user_name, password).create()
                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/psj9vpbgqlxdywqqyrlh2a2i2qs1hd6y-python3.13-librespot-0.0.9/lib/python3.13/site-packages/librespot/core.py", line 1276, in create
    session = Session(
        Session.Inner(
    ...<6 lines>...
        ApResolver.get_random_accesspoint(),
    )
  File "/nix/store/psj9vpbgqlxdywqqyrlh2a2i2qs1hd6y-python3.13-librespot-0.0.9/lib/python3.13/site-packages/librespot/core.py", line 678, in __init__
    self.connection = Session.ConnectionHolder.create(address, None)
                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/psj9vpbgqlxdywqqyrlh2a2i2qs1hd6y-python3.13-librespot-0.0.9/lib/python3.13/site-packages/librespot/core.py", line 1520, in create
    sock.connect((ap_address, ap_port))
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
ConnectionRefusedError: [Errno 111] Connection refused
```
### Steps to reproduce
```bash
$ nix-shell -p zotify
$ zotify <some-url>
```
### Expected behaviour

`zotify` should download the playlist

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The latest commit for `zotify` was more than a year ago. Perhaps the package should just be removed from nixpkgs?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`

### Notify maintainers

@bwkam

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446383
