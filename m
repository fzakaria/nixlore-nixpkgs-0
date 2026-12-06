From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blueman: fix CloseRFCOMM method
Date: Sun, 06 Dec 2026 23:50:07 +0000
Message-ID: <598510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598510
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 problems:

* `ps` was not in `PATH`
* `blueman` overrode the `PATH` set by the wrapper
* The `CloseRFCOMM` method looked for the non-wrapped process name (`blueman-rfcomm-watcher /dev/rfcommN` instead of `.blueman-rfcomm-watcher-wrapped /dev/rfcommN`)

Fixes:
```console
$ sudo touch /dev/rfcomm0      
                                                                                                                                                                           
$ busctl call org.blueman.Mechanism /org/blueman/mechanism org.blueman.Mechanism OpenRFCOMM n 0

$ ps -eo user,pid,args | grep 'blueman-rfcomm-watcher'
root      157595 /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python /nix/store/0639jl6z0g9mngln7n9v1vq2c9k9y2fp-blueman-2.4.6/libexec/.blueman-rfcomm-watcher-wrapped /dev/rfcomm0

$ busctl call org.blueman.Mechanism /org/blueman/mechanism org.blueman.Mechanism CloseRFCOMM n 0
Call failed: Traceback (most recent call last):
  File "/nix/store/0639jl6z0g9mngln7n9v1vq2c9k9y2fp-blueman-2.4.6/lib/python3.14/site-packages/blueman/main/DbusService.py", line 156, in _handle_method_call
    ok(method(*args))
       ~~~~~~^^^^^^^
  File "/nix/store/0639jl6z0g9mngln7n9v1vq2c9k9y2fp-blueman-2.4.6/lib/python3.14/site-packages/blueman/plugins/mechanism/Rfcomm.py", line 17, in _close_rfcomm
    out, err = subprocess.Popen(['ps', '-e', 'o', 'pid,args'], stdout=subprocess.PIPE).communicate()
               ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py", line 1990, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'ps'

$ ps -eo user,pid,args | grep 'blueman-rfcomm-watcher'
root      157595 /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python /nix/store/0639jl6z0g9mngln7n9v1vq2c9k9y2fp-blueman-2.4.6/libexec/.blueman-rfcomm-watcher-wrapped /dev/rfcomm0
```
Clean up:
```console
$ sudo pkill -f '.blueman-rfcomm-watcher-wrapped /dev/rfcomm0'
$ sudo rm /dev/rfcomm0
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598510
base-commit: 78d4db283fc9774569f489427dc772b24bdfa08a
