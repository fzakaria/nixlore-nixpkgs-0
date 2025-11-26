From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Wed, 26 Nov 2025 19:04:44 +0000
Message-ID: <455889.c3582812199@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3582812199
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This very well might be a PEBKAC, but activating ceph OSDs[2] failed for me[3] when trying to use this PR as an overlay[1].

I suspect this might be caused by python importlib shenanigans, as the code surrounding the failing part is:
```
10:try:
11:    from importlib.metadata import entry_points
12:
13:    def get_entry_points(group: str):  # type: ignore
14:        return entry_points().get(group, [])  # type: ignore
15:except ImportError:
```
[1]:
```nix
  nixpkgsCeph = pkgs.fetchFromGitHub {
    owner = "nixos";
    repo = "nixpkgs";
    rev = "e73414dce1b45db6119eb6c25ab4760734f6e0fe";
    sha256 = "sha256-38D40MYOuso2QuGePuaQrI7UzAf9vttMEnqA0fiCSqc=";
  };

[ ... ]

      overlays = [
        (self: super: {
          inherit (import nixpkgsCeph { system = "x86_64-linux"; }) ceph;
        })
      ];
```
[2]: `ceph-volume lvm activate --bluestore --no-systemd 15 …`

[3]:
```
exception caught by decorator
Traceback (most recent call last):
  File "/nix/store/01df67x6jgh8cafgv88hbidv2nsv7qbj-ceph-19.2.3/lib/python3.12/site-packages/ceph_volume/decorators.py", line 59, in newfunc
    return f(*a, **kw)
           ^^^^^^^^^^^
  File "/nix/store/01df67x6jgh8cafgv88hbidv2nsv7qbj-ceph-19.2.3/lib/python3.12/site-packages/ceph_volume/main.py", line 118, in main
    self.enable_plugins()
  File "/nix/store/01df67x6jgh8cafgv88hbidv2nsv7qbj-ceph-19.2.3/lib/python3.12/site-packages/ceph_volume/main.py", line 83, in enable_plugins
    plugins = _load_library_extensions()
              ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/01df67x6jgh8cafgv88hbidv2nsv7qbj-ceph-19.2.3/lib/python3.12/site-packages/ceph_volume/main.py", line 188, in _load_library_extensions
    for ep in get_entry_points(group=group):
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/01df67x6jgh8cafgv88hbidv2nsv7qbj-ceph-19.2.3/lib/python3.12/site-packages/ceph_volume/main.py", line 14, in get_entry_points
    return entry_points().get(group, [])  # type: ignore
           ^^^^^^^^^^^^^^^^^^
AttributeError: 'EntryPoints' object has no attribute 'get'
-->  AttributeError: 'EntryPoints' object has no attribute 'get'
```
edit:
This particular problem can be solved by adding another patch on ceph:
```nix
              (pkgs.fetchpatch {
                url = "https://github.com/ceph/ceph/commit/8c78a22d2cf69892570f635735d9735169b64a75.patch";
                hash = "sha256-QnlSGJw0lRdXoLaf58/yXr3ArAut40dSnkA3TFeFJNE=";
              })
```
but after that we hit problems with `ceph-mgr`, which we didn't investigate further (rolled back to previous versions):
```
ceph-mgr[29638]: 2025-11-26T20:41:49.400+0100 7f30e18bf900 -1 mgr[py] Traceback (most recent call last):
ceph-mgr[29638]:   File "/nix/store/fllm5is0r4zh6sl4qapbhf7rklhlla7k-ceph-19.2.3-lib/lib/ceph/mgr/mgr_module.py", line 30, in <module>
ceph-mgr[29638]:     from mgr_util import profile_method
ceph-mgr[29638]:   File "/nix/store/fllm5is0r4zh6sl4qapbhf7rklhlla7k-ceph-19.2.3-lib/lib/ceph/mgr/mgr_util.py", line 6, in <module>
ceph-mgr[29638]:     import bcrypt
ceph-mgr[29638]:   File "/nix/store/p8fvcvb8jv49fv0vigwlvrd4zyhlcal6-python3-3.12.11-env/lib/python3.12/site-packages/bcrypt/__init__.py", line 13, in <module>
ceph-mgr[29638]:     from ._bcrypt import (
ceph-mgr[29638]: ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576
ceph-mgr[29638]: 2025-11-26T20:41:49.401+0100 7f30e18bf900 -1 mgr[py] Class not found in module 'osd_perf_query'
ceph-mgr[29638]: 2025-11-26T20:41:49.401+0100 7f30e18bf900 -1 mgr[py] Error loading module 'osd_perf_query': (22) Invalid argument
```
