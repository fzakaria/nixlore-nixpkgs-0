From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] podman: 5.8.2 -> 5.8.4
Date: Wed, 08 Jul 2026 17:35:45 +0000
Message-ID: <536367.c4917516569@nixpkgs.nixlore.dev>
In-Reply-To: <536367@nixpkgs.nixlore.dev>
References: <536367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536367#issuecomment-4917516569
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536367 --checkout base --package apx-gui --package python314Packages.ansible-builder --package ramalama --package ansible-navigator --package apx --package podman --package ansible-builder --package sh4d0wup --package out-of-tree --package snouty --package podman-desktop --package glances`
Commit: `081b0ae6ff23ba4033cd6c9392128c710c9201cd`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- ansible-builder
- ansible-navigator
- apx
- apx-gui
- glances
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup
- snouty

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- snouty

  :white_check_mark: 10 packages built:

- ansible-builder
- ansible-navigator
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup

---

glances
<pre>glances/plugins/ip/__init__.py:153: in get_stats_for_local_input
    if self.get_first_ip(stats):
       ^^^^^^^^^^^^^^^^^^^^^^^^
glances/plugins/ip/__init__.py:103: in get_first_ip
    stats[&#x27;address&#x27;], stats[&#x27;mask&#x27;] = get_ip_address()
                                      ^^^^^^^^^^^^^^^^
glances/globals.py:751: in get_ip_address
    stats = psutil.net_if_stats()
            ^^^^^^^^^^^^^^^^^^^^^
/nix/store/h4xkg8s7l4d3hwy3iy1qr6kz9bcrn28h-python3.13-psutil-7.2.2/lib/python3.13/site-packages/psutil/__init__.py:2300: in net_if_stats
    return _psplatform.net_if_stats()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/h4xkg8s7l4d3hwy3iy1qr6kz9bcrn28h-python3.13-psutil-7.2.2/lib/python3.13/site-packages/psutil/_pslinux.py:1005: in net_if_stats
    duplex, speed = cext.net_if_duplex_speed(name)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   OSError: [Errno 25] Inappropriate ioctl for device (originated from ioctl(SIOCETHTOOL))
=========================== short test summary info ============================
ERROR tests/test_api.py - OSError: [Errno 25] Inappropriate ioctl for device (originated from ioctl(S...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
============ 1 skipped, 15 deselected, 1 error in 174.66s (0:02:54) ============</pre>

snouty
<pre>   Compiling proc-macro2 v1.0.106
   Compiling unicode-ident v1.0.24
   Compiling quote v1.0.45
   Compiling libc v0.2.184
   Compiling memchr v2.8.0
   Compiling autocfg v1.5.0
   Compiling zmij v1.0.21
   Compiling serde_core v1.0.228
   Compiling cfg-if v1.0.4
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)

error: could not compile `quote` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `zmij` (build script) due to 1 previous error
error: could not compile `serde_core` (build script) due to 1 previous error
error: could not compile `proc-macro2` (build script) due to 1 previous error
error: could not compile `libc` (build script) due to 1 previous error
error: command `/nix/store/1pyc40aar7cymg1i1hvlrhnp3mcdva50-cargo-1.95.0/bin/cargo test --no-run --message-format json-render-diagnostics --profile release --target aarch64-unknown-linux-gnu --offline` exited with code 101</pre>
