From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jetbrains.*-oss: updater: handle error on unreleased source versions
Date: Thu, 29 Jan 2026 16:00:56 +0000
Message-ID: <485078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485078
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a small issue that happens right now, because the commercial PyCharm 2025.3.2 is already released but JetBrains hasn't released a source release of it yet via Git tag.

Before the script would output:
```
[i] running jetbrains updater with: UpdaterConfig(nixpkgs_root=PosixPath('/home/marco/dev/nixpkgs'), jetbrains_root=PosixPath('/home/marco/dev/nixpkgs/pkgs/applications/editors/jetbrains'), ide='pycharm-oss', old_version=None, no_bin=False, no_src=False, no_maven_deps=False)
[.] found IDEs to update: pycharm-oss
[@] updating IDE pycharm-oss
[-] Checking for updates from https://www.jetbrains.com/updates/updates.xml
[*] Prefetching IntelliJ community source code...
Traceback (most recent call last):
  File "/var/cache/nixpkgs-update/worker/worktree/jetbrains.pycharm-oss/pkgs/applications/editors/jetbrains/updater/main.py", line 82, in <module>
    main()
    ~~~~^^
  File "/var/cache/nixpkgs-update/worker/worktree/jetbrains.pycharm-oss/pkgs/applications/editors/jetbrains/updater/main.py", line 76, in main
    run_src_update(ide, info, config)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/var/cache/nixpkgs-update/worker/worktree/jetbrains.pycharm-oss/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py", line 154, in run_src_update
    intellij_hash, intellij_outpath = prefetch_intellij_community(variant, info.version)
                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/var/cache/nixpkgs-update/worker/worktree/jetbrains.pycharm-oss/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py", line 75, in prefetch_intellij_community
    prefetch = run_command(
        [
    ...<8 lines>...
        ]
    )
  File "/var/cache/nixpkgs-update/worker/worktree/jetbrains.pycharm-oss/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py", line 10, in run_command
    result = subprocess.run(cmd, capture_output=True, check=True, text=True, **kwargs)
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix-prefetch-url', '--print-path', '--unpack', '--name', 'source', '--type', 'sha256', 'https://github.com/jetbrains/intellij-community/archive/pycharm/2025.3.2.tar.gz']' returned non-zero exit status 1.

```
Now it outputs a more clear error message (and just continues with the next IDE if you bulk update, instead of failing):
```
[i] running jetbrains updater with: UpdaterConfig(nixpkgs_root=PosixPath('/home/marco/dev/nixpkgs'), jetbrains_root=PosixPath('/home/marco/dev/nixpkgs/pkgs/applications/editors/jetbrains'), ide='pycharm-oss', old_version=None, no_bin=False, no_src=False, no_maven_deps=False)
[.] found IDEs to update: pycharm-oss
[@] updating IDE pycharm-oss
[-] Checking for updates from https://www.jetbrains.com/updates/updates.xml
[*] Prefetching IntelliJ community source code...
[!] Unable to fetch sources for version 2025.3.2. This probably means, that JetBrains has not published a source release yet for this version. Check: https://github.com/JetBrains/intellij-community/releases and https://github.com/JetBrains/android/tags
[!] Skipping update of pycharm-oss.
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485078
base-commit: a8d5a7b7bd6f2bef8a98d84ea3b2deb25611c5e9
