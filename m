From: "matejcik" <matejcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uv: uv sync fails in docker when build backend is uv_build with a higher version
Date: Thu, 04 Sep 2025 09:38:38 +0000
Message-ID: <440101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440101
X-GitHub-Login: matejcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

under various versions of python and uv from various snapshots of unstable, including today's current

and **in Docker only**

an editable Python project with uv_build backend is failing on a completely nonsense error

> No such file or directory: '/root/.cache/uv/builds-v0/.tmpH8UNsb/bin/uv-build'

### Steps to reproduce

install Dockerized version of nix, e.g.:
`docker pull nixos/nix`

start a shell inside the container:
`docker run -it nixos/nix`

launch a nix-shell with uv and python3:
`nix-shell -p uv python3`

create the following reproducer script `repro.sh`:
```sh
# initialize an empty uv project
uv init example
cd example

# use uv_build build system
cat >>pyproject.toml <<EOF
[build-system]
requires = ["uv_build>=0.8.14,<0.9.0"]
build-backend = "uv_build"
EOF

# create basic package structure
mkdir -p src/example
touch src/example/__init__.py

# sync project
uv sync
```
run it in the shell:
`bash repro.sh`

**Expected behavior:**
sync should succeed.
Example output:
```
Initialized project `example` at `/home/matejcik/a/example`
Using CPython 3.12.3 interpreter at: /usr/bin/python3.12
Creating virtual environment at: .venv
Resolved 1 package in 15ms
      Built example @ file:///home/matejcik/a/example
Prepared 1 package in 109ms
Installed 1 package in 0.55ms
 + example==0.1.0 (from file:///home/matejcik/a/example)
```
**Actual behavior:**
stack trace about "no such file or directory: uv_build"

full stack trace
```

[nix-shell:~]# bash repro.sh 
Initialized project `example` at `/root/example`
Using CPython 3.12.11 interpreter at: /nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/bin/python3.12
Creating virtual environment at: .venv
Resolved 1 package in 14ms
  x Failed to build `example @ file:///root/example`
  |-> The build backend returned an error
  `-> Call to `uv_build.build_editable` failed (exit status: 1)

      [stderr]
      Traceback (most recent call last):
        File "<string>", line 11, in <module>
        File "/root/.cache/uv/builds-v0/.tmpH8UNsb/lib/python3.12/site-packages/uv_build/__init__.py", line 125, in build_editable
          return call(args, config_settings)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^
        File "/root/.cache/uv/builds-v0/.tmpH8UNsb/lib/python3.12/site-packages/uv_build/__init__.py", line 54, in call
          result = subprocess.run(
                   ^^^^^^^^^^^^^^^
        File "/nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/lib/python3.12/subprocess.py", line 548, in run
          with Popen(*popenargs, **kwargs) as process:
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^
        File "/nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/lib/python3.12/subprocess.py", line 1026, in __init__
          self._execute_child(args, executable, preexec_fn, close_fds,
        File "/nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/lib/python3.12/subprocess.py", line 1955, in _execute_child
          raise child_exception_type(errno_num, err_msg, err_filename)
      FileNotFoundError: [Errno 2] No such file or directory: '/root/.cache/uv/builds-v0/.tmpH8UNsb/bin/uv-build'

      hint: This usually indicates a problem with the package or the build environment.
```
### Expected behaviour

the command should succeed, like it does outside Docker

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

same version of uv on a non-nix docker works fine
same version of uv on a non-dockerized nix works fine
using upstream-downloaded uv in dockerized nix, after patchelf, works fine
uv with a different build backend works fine

it's just that
* distributed uv
* inside dockerized nix

My thought is, uv is trying something clever with hardlinks, and that's failing in nix + docker in particular for some reason.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4-060804-generic`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/s9la99f4hnhwdqylg4q26rw4v1grcpib-source`

### Notify maintainers

@bengsparks @GaetanLepage @Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440101
