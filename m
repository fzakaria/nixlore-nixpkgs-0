From: "Lgmrszd" <Lgmrszd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thonny: "Interpreter" tab missing
Date: Thu, 23 Oct 2025 23:33:45 +0000
Message-ID: <455064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455064
X-GitHub-Login: Lgmrszd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In Thonny editor Options dialog, the tab for interpreter settings is missing and there is an error in the standard output.

### Steps to reproduce

1. Run Thonny via `nix run nixpkgs#thonny`
2. Select "Tools" -> "Options..."
3. Observe that the "Interpreter" tab (usually located between "General" and "Editor") is missing, and the error in the output.

### Expected behaviour

There should be "Interpreter" tab

### Screenshots

https://github.com/user-attachments/assets/0cc8ee72-1e32-4b22-bc79-e37ac8921568

### Relevant log output
```console
03:18:39.382 [MainThread] ERROR   thonny.config_ui: Could not create configuration page interpreter
Traceback (most recent call last):
  File "/nix/store/d7jdmxc4qh464z5kwc6qm2pljb2rk6q9-thonny-4.1.7/lib/python3.13/site-packages/thonny/config_ui.py", line 64, in __init__
    page = page_class(spacer)
  File "/nix/store/d7jdmxc4qh464z5kwc6qm2pljb2rk6q9-thonny-4.1.7/lib/python3.13/site-packages/thonny/plugins/backend_config_page.py", line 117, in __init__
    self._combo_variable.trace("w", self._backend_changed)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l1hfxcq226vixijjwkd1zpndfy01hn7d-python3.13-tkinter-3.13.7/lib/python3.13/site-packages/tkinter/__init__.py", line 506, in trace_variable
    self._tk.call("trace", "variable", self._name, mode, cbname)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_tkinter.TclError: bad option "variable": must be add, info, or remove
```
### Additional context

I suspect this is a packaging issue, because the latest version (4.1.7) was released on Dec 16 2024 and the problem wasn't present earlier this year. There seems to be no currently opened issues on their tracker, but there was a similar one: https://github.com/thonny/thonny/issues/2763

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-zen1, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-pre20251015-dev_cac395f
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lgm/.config/nix/nix.conf:/home/lgm/.config/kdedefaults/nix/nix.conf:/nix/store/4albkh39zmj8l2ry2k63nd07k1rxvrz6-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/vn7cqrkf9bpy2c6k8zly1swcpa7yvky9-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/733kipy3lrla6ym7vkxzyxmr4q73ngh2-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/lgm/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lgm/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lgm/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lgm/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0k71kdvr8k91awy8x6whabp2ryzap7w7-lix-2.94.0-pre20251015-dev_cac395f/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixPath`

### Notify maintainers

@leenaars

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455064
