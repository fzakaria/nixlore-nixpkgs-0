From: "Curstantine" <Curstantine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: No such file or directory: 'fvs2'
Date: Sun, 19 Apr 2026 06:13:12 +0000
Message-ID: <511314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511314
X-GitHub-Login: Curstantine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When launching bottles or switching to a bottle, the following error occurs:
```
[Errno 2] No such file or directory: 'fvs2'  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/backend/utils/threading.py", line 73, in __target
    result = self.task_func(*args, **kwargs)

  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/frontend/views/bottle_versioning.py", line 228, in _fetch
    res = self.versioning_manager.list_states(config, check_dirty=False)

  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/backend/managers/versioning.py", line 185, in list_states
    repo = FVSRepo(
        repo_path=ManagerUtils.get_bottle_path(config),
        use_compression=config.Parameters.versioning_compression,
    )

  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 48, in __init__
    self._init_repo()
    ~~~~~~~~~~~~~~~^^

  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 68, in _init_repo
    res = self._run_cmd("init", check=False)

  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 57, in _run_cmd
    return subprocess.run(cmd, cwd=self._repo_path, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, check=check)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py", line 554, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^

  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py", line 1991, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
```
If bottles was launched through the terminal, the following error can be seen when opening a bottle:
```
11:35:13 (ERROR) Error while running async job: <function VersioningView.update.<locals>._fetch at 0x7f51bdd12020>
        Exception: [Errno 2] No such file or directory: 'fvs2'


(bottles:24126): Gtk-WARNING **: 11:35:13.996: Allocating size to GtkBox 0x55b1f8fc4400 without calling gtk_widget_measure(). How does the code know the size to allocate?
  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/backend/utils/threading.py", line 73, in __target
    result = self.task_func(*args, **kwargs)
  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/frontend/views/bottle_versioning.py", line 228, in _fetch
    res = self.versioning_manager.list_states(config, check_dirty=False)
  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/backend/managers/versioning.py", line 185, in list_states
    repo = FVSRepo(
        repo_path=ManagerUtils.get_bottle_path(config),
        use_compression=config.Parameters.versioning_compression,
    )
  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 48, in __init__
    self._init_repo()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 68, in _init_repo
    res = self._run_cmd("init", check=False)
  File "/nix/store/h8fjxmzipn5vgglw90cmmhr2smhzayja-bottles-unwrapped-63.2/share/bottles/bottles/fvs/repo.py", line 57, in _run_cmd
    return subprocess.run(cmd, cwd=self._repo_path, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, check=check)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py", line 554, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py", line 1991, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
```
### Steps to reproduce

Launch bottles or switch to a bottle after launcher the application through the terminal.

### Expected behaviour

For the bottle toSimilar reports have been made to upstream, but they were closed indicating a packaging issues. One of these can be found here: https://github.com/bottlesdevs/Bottles/issues/4450

As a side note, I believe vulkan stopped working ever since this error started popping up.
```
11:38:49 (WARNING) Skipping dxvk installation: Vulkan is not available on this system.
11:38:49 (WARNING) Skipping nvapi installation: Vulkan is not available on this system.
11:38:49 (WARNING) Skipping vkd3d installation: Vulkan is not available on this system.
```### Screenshots

https://github.com/user-attachments/assets/355b0c22-d2b3-4bc5-8c2f-b1a939bb6d63

### Additional context

Similar reports have been made to upstream, but they were closed indicating a packaging issues. One of these can be found here: https://github.com/bottlesdevs/Bottles/issues/4450

As a side note, I believe vulkan stopped working ever since this error started popping up.
```
11:38:49 (WARNING) Skipping dxvk installation: Vulkan is not available on this system.
11:38:49 (WARNING) Skipping nvapi installation: Vulkan is not available on this system.
11:38:49 (WARNING) Skipping vkd3d installation: Vulkan is not available on this system.
```
### System metadata

curstantine@maomao ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

### Notify maintainers

@psydvl @SCOTT-HAMILTON @Gliczy @XBagon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/511314
