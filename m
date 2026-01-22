From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains: update script failure
Date: Thu, 22 Jan 2026 15:51:10 +0000
Message-ID: <482725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482725
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `pkgs/applications/editors/jetbrains/updater/main.py` currently fails with:
```
[*] Prefetching IntelliJ community source code...
Traceback (most recent call last):
  File "/home/jw/projects/nixpkgs/pkgs/applications/editors/jetbrains/./updater/main.py", line 82, in <module>
    main()
    ~~~~^^
  File "/home/jw/projects/nixpkgs/pkgs/applications/editors/jetbrains/./updater/main.py", line 76, in main
    run_src_update(ide, info, config)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/home/jw/projects/nixpkgs/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py", line 154, in run_src_update
    intellij_hash, intellij_outpath = prefetch_intellij_community(
                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        variant, info.build_number
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/home/jw/projects/nixpkgs/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/update_src.py", line 75, in prefetch_intellij_community
    prefetch = run_command(
        [
    ...<8 lines>...
        ]
    )
  File "/home/jw/projects/nixpkgs/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/util.py", line 10, in run_command
    result = subprocess.run(cmd, capture_output=True, check=True, text=True, **kwargs)
  File "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix-prefetch-url', '--print-path', '--unpack', '--name', 'source', '--type', 'sha256', 'https://github.com/jetbrains/intellij-community/archive/idea/253.30387.90.tar.gz']' returned non-zero exit status 1.
```
### Steps to reproduce

Run the updater with no args.

### Expected behaviour

Updater should not fail

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 25.11 (Xantusia), 25.11.4420.3ceaaa8bc963`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(jw): `""`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/hqb4sx8i2hb0255myclq1ywgckz371cy-nixos-25.11/nixos`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482725
