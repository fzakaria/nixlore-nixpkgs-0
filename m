From: "thesketh" <thesketh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poetry: poetry (2.1.4) packaged with incompatible virtualenv version (20.33.1)
Date: Tue, 02 Sep 2025 11:10:30 +0000
Message-ID: <439512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439512
X-GitHub-Login: thesketh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`poetry` is packaged with an incorrect version of virtualenv, which means that it is unable to use Python versions other than the bundled Python 3.13.

See related `poetry` bug: https://github.com/python-poetry/poetry/issues/10527

Workaround is reverting to poetry 2.1.3.

### Steps to reproduce

- Install `poetry` and `python312`
- Run `poetry -vvv env use $(which python3.12)` in a Python project with a pyproject.toml (example in the linked poetry ticket)
- Observe that the output says `virtualenv = 20.33.1`, an incompatible version

### Expected behaviour

The virtualenv version in the poetry package should be (>=20.26.6,<20.33.0)

### Screenshots

_No response_

### Relevant log output
```console
Loading configuration file /home/user/.config/pypoetry/config.toml
[findpython:findpython] Running script: ['/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python', '-EsSc', 'import sys; print(sys.executable)']
Found: /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python
[findpython:findpython] Running script: ['/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python', '-EsSc', 'import platform; print(platform.python_version())']
[findpython:findpython] Running script: ['/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12', '-EsSc', 'import platform; print(platform.python_version())']
Creating virtualenv project_name in /home/user/.../project_name/.venv
[findpython:findpython] Running script: ['/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12', '-EsSc', 'import sys; print(sys.executable)']
[virtualenv:virtualenv.discovery.builtin] find interpreter for spec PythonSpec(path=/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13)
[virtualenv:virtualenv.info] filesystem is case-sensitive
[virtualenv:virtualenv.discovery.builtin] proposed PythonInfo(spec=CPython3.13.6.final.0-64, exe=/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13, platform=linux, version='3.13.6 (main, Aug  6 2025, 13:05:20) [GCC 14.3.0]', encoding_fs_io=utf-8-utf-8)
[virtualenv:virtualenv.discovery.builtin] accepted PythonInfo(spec=CPython3.13.6.final.0-64, exe=/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13, platform=linux, version='3.13.6 (main, Aug  6 2025, 13:05:20) [GCC 14.3.0]', encoding_fs_io=utf-8-utf-8)
[virtualenv:virtualenv.info] symlink on filesystem does work
[virtualenv:virtualenv.seed.embed.base_embed] The --no-wheel and --wheel options are deprecated. They have no effect for Python > 3.8 as wheel is no longer bundled in virtualenv.
[virtualenv:virtualenv.run.session] create virtual environment via CPython3Posix(dest=/home/user/.../project_name/.venv, clear=False, no_vcs_ignore=False, global=False)
[virtualenv:virtualenv.util.path._sync] create folder /home/user/.../project_name/.venv/bin
[virtualenv:virtualenv.util.path._sync] create folder /home/user/.../project_name/.venv/lib/python3.13/site-packages
[virtualenv:virtualenv.create.pyenv_cfg] write /home/user/.../project_name/.venv/pyvenv.cfg
[virtualenv:virtualenv.create.pyenv_cfg]        home = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin
[virtualenv:virtualenv.create.pyenv_cfg]        implementation = CPython
[virtualenv:virtualenv.create.pyenv_cfg]        version_info = 3.13.6.final.0
[virtualenv:virtualenv.create.pyenv_cfg]        virtualenv = 20.33.1
[virtualenv:virtualenv.create.pyenv_cfg]        include-system-site-packages = false
[virtualenv:virtualenv.create.pyenv_cfg]        base-prefix = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
[virtualenv:virtualenv.create.pyenv_cfg]        base-exec-prefix = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
[virtualenv:virtualenv.create.pyenv_cfg]        base-executable = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13
[virtualenv:virtualenv.util.path._sync] symlink /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13 to /home/user/.../project_name/.venv/bin/python
[virtualenv:virtualenv.create.via_global_ref.api] create virtualenv import hook file /home/user/.../project_name/.venv/lib/python3.13/site-packages/_virtualenv.pth
[virtualenv:virtualenv.create.via_global_ref.api] create /home/user/.../project_name/.venv/lib/python3.13/site-packages/_virtualenv.py
[virtualenv:virtualenv.run.session] ============================== target debug ==============================
[virtualenv:virtualenv.create.creator] debug via /home/user/.../project_name/.venv/bin/python /nix/store/dnm7lh0q6vk5gfw471c4fs7nkwxif32d-python3.13-virtualenv-20.33.1/lib/python3.13/site-packages/virtualenv/create/debug.py
[virtualenv:virtualenv.run.session] {
[virtualenv:virtualenv.run.session]   "sys": {
[virtualenv:virtualenv.run.session]     "executable": "/home/user/.../project_name/.venv/bin/python",
[virtualenv:virtualenv.run.session]     "_base_executable": "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13",
[virtualenv:virtualenv.run.session]     "prefix": "/home/user/.../project_name/.venv",
[virtualenv:virtualenv.run.session]     "base_prefix": "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6",
[virtualenv:virtualenv.run.session]     "real_prefix": null,
[virtualenv:virtualenv.run.session]     "exec_prefix": "/home/user/.../project_name/.venv",
[virtualenv:virtualenv.run.session]     "base_exec_prefix": "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6",
[virtualenv:virtualenv.run.session]     "path": [
[virtualenv:virtualenv.run.session]       "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python313.zip",
[virtualenv:virtualenv.run.session]       "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13",
[virtualenv:virtualenv.run.session]       "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/lib-dynload",
[virtualenv:virtualenv.run.session]       "/home/user/.../project_name/.venv/lib/python3.13/site-packages"
[virtualenv:virtualenv.run.session]     ],
[virtualenv:virtualenv.run.session]     "meta_path": [
[virtualenv:virtualenv.run.session]       "<class '_virtualenv._Finder'>",
[virtualenv:virtualenv.run.session]       "<class '_frozen_importlib.BuiltinImporter'>",
[virtualenv:virtualenv.run.session]       "<class '_frozen_importlib.FrozenImporter'>",
[virtualenv:virtualenv.run.session]       "<class '_frozen_importlib_external.PathFinder'>"
[virtualenv:virtualenv.run.session]     ],
[virtualenv:virtualenv.run.session]     "fs_encoding": "utf-8",
[virtualenv:virtualenv.run.session]     "io_encoding": "utf-8"
[virtualenv:virtualenv.run.session]   },
[virtualenv:virtualenv.run.session]   "version": "3.13.6 (main, Aug  6 2025, 13:05:20) [GCC 14.3.0]",
[virtualenv:virtualenv.run.session]   "makefile_filename": "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/config-3.13-x86_64-linux-gnu/Makefile",
[virtualenv:virtualenv.run.session]   "os": "<module 'os' (frozen)>",
[virtualenv:virtualenv.run.session]   "site": "<module 'site' (frozen)>",
[virtualenv:virtualenv.run.session]   "datetime": "<module 'datetime' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/datetime.py'>",
[virtualenv:virtualenv.run.session]   "math": "<module 'math' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/lib-dynload/math.cpython-313-x86_64-linux-gnu.so'>",
[virtualenv:virtualenv.run.session]   "json": "<module 'json' from '/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/json/__init__.py'>"
[virtualenv:virtualenv.run.session] }
[virtualenv:virtualenv.run.session] add seed packages via FromAppData(download=False, pip=bundle, via=copy, app_data_dir=/home/user/.local/share/virtualenv)
[virtualenv:virtualenv.seed.embed.via_app_data.via_app_data] install pip from wheel /nix/store/dnm7lh0q6vk5gfw471c4fs7nkwxif32d-python3.13-virtualenv-20.33.1/lib/python3.13/site-packages/virtualenv/seed/wheels/embed/pip-25.1.1-py3-none-any.whl via CopyPipInstall
[filelock:filelock] Attempting to acquire lock 125773243739376 on /home/user/.local/share/virtualenv/wheel/3.13/image/1/CopyPipInstall/pip-25.1.1-py3-none-any.lock
[filelock:filelock] Lock 125773243739376 acquired on /home/user/.local/share/virtualenv/wheel/3.13/image/1/CopyPipInstall/pip-25.1.1-py3-none-any.lock
[filelock:filelock] Attempting to release lock 125773243739376 on /home/user/.local/share/virtualenv/wheel/3.13/image/1/CopyPipInstall/pip-25.1.1-py3-none-any.lock
[filelock:filelock] Lock 125773243739376 released on /home/user/.local/share/virtualenv/wheel/3.13/image/1/CopyPipInstall/pip-25.1.1-py3-none-any.lock
[virtualenv:virtualenv.util.path._sync] copy directory /home/user/.local/share/virtualenv/wheel/3.13/image/1/CopyPipInstall/pip-25.1.1-py3-none-any/pip to /home/user/.../project_name/.venv/lib/python3.13/site-packages/pip
[virtualenv:virtualenv.util.path._sync] copy directory /home/user/.local/share/virtualenv/wheel/3.13/image/1/CopyPipInstall/pip-25.1.1-py3-none-any/pip-25.1.1.dist-info to /home/user/.../project_name/.venv/lib/python3.13/site-packages/pip-25.1.1.dist-info
[virtualenv:virtualenv.util.path._sync] copy /home/user/.local/share/virtualenv/wheel/3.13/image/1/CopyPipInstall/pip-25.1.1-py3-none-any/pip-25.1.1.virtualenv to /home/user/.../project_name/.venv/lib/python3.13/site-packages/pip-25.1.1.virtualenv
[distlib:distlib.util] changing mode of /home/user/.../project_name/.venv/bin/pip3 to 775
[distlib:distlib.util] changing mode of /home/user/.../project_name/.venv/bin/pip3.13 to 775
[distlib:distlib.util] changing mode of /home/user/.../project_name/.venv/bin/pip to 775
[distlib:distlib.util] changing mode of /home/user/.../project_name/.venv/bin/pip-3.13 to 775
[virtualenv:virtualenv.seed.embed.via_app_data.pip_install.base] generated console scripts pip-3.13 pip pip3 pip3.13
[virtualenv:virtualenv.run.session] add activators for Bash, CShell, Fish, Nushell, PowerShell, Python
[virtualenv:virtualenv.create.pyenv_cfg] write /home/user/.../project_name/.venv/pyvenv.cfg
[virtualenv:virtualenv.create.pyenv_cfg]        home = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin
[virtualenv:virtualenv.create.pyenv_cfg]        implementation = CPython
[virtualenv:virtualenv.create.pyenv_cfg]        version_info = 3.13.6.final.0
[virtualenv:virtualenv.create.pyenv_cfg]        virtualenv = 20.33.1
[virtualenv:virtualenv.create.pyenv_cfg]        include-system-site-packages = false
[virtualenv:virtualenv.create.pyenv_cfg]        base-prefix = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
[virtualenv:virtualenv.create.pyenv_cfg]        base-exec-prefix = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6
[virtualenv:virtualenv.create.pyenv_cfg]        base-executable = /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13
[virtualenv:virtualenv.create.pyenv_cfg]        prompt = project_name3.12
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-26-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q3i1llg5ksykknpydfg84f8jz1nbnbhv-nixpkgs/nixpkgs`

### Notify maintainers

@jbaum98 @dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439512
