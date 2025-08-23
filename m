From: "kortschak" <kortschak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qmk: compile firmware fails with "Could not find module appdirs!"
Date: Sat, 23 Aug 2025 23:51:07 +0000
Message-ID: <436315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436315
X-GitHub-Login: kortschak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I attempting to build a Framework 16 keyboard firmware from within the github.com/FrameworkComputer/qmk_firmware repository (at v0.2.9).

After running `qmk setup` and then `qmk compile -kb framework/ansi` the compilation fails due to missing dependencies.

```
Could not find module appdirs!
Would you like to install the required Python modules? [y/n] y
/nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/bin/python3.12: No module named pip
/home/username/qmk_firmware/lib/python/qmk/decorators.py:20: UserWarning: cli._subcommand has been deprecated, please use cli.subcommand_name to get the subcommand name instead.
  if cli.config_source[cli._subcommand.__name__]['keyboard'] != 'argument':
/home/username/qmk_firmware/lib/python/qmk/decorators.py:40: UserWarning: cli._subcommand has been deprecated, please use cli.subcommand_name to get the subcommand name instead.
  if cli.config_source[cli._subcommand.__name__]['keymap'] != 'argument':
Ψ Compiling keymap with make --jobs=1 framework/ansi:username


QMK Firmware v0.2.9

Please run `/nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/bin/python3.12 -m pip install -r /home/username/qmk_firmware/requirements.txt` to install required python dependencies.
```

### Steps to reproduce

1. `git clone git@github.com:FrameworkComputer/qmk_firmware
2. `cd qmk_firmware`
3. `git checkout v0.2.9`
4. `qmk setup` with defaults
5. `qmk compile -kb framework/ansi -km default`

### Expected behaviour

Successful compilation of firmware.

### Screenshots

_No response_

### Relevant log output

```console
~/qmk_firmware [:9388622] ❯❯❯ qmk setup                                 
Ψ Found qmk_firmware at /home/username/qmk_firmware.
What do you want to do?
	1. Delete and reclone qmk/qmk_firmware
	2. Delete and clone a different fork
	3. Keep it and continue
Please enter your choice: [3] 
Ψ QMK Doctor is checking your environment.
Ψ CLI version: 1.1.7
Ψ QMK home: /home/username/qmk_firmware
Ψ Detected Linux (NixOS 25.05 (Warbler)).
Ψ Git branch: HEAD
Ψ Repo version: v0.2.9
⚠ The official repository does not seem to be configured as git remote "upstream".
Ψ All dependencies are installed.
Ψ Found arm-none-eabi-gcc version 14.2.1
Ψ Found avr-gcc version 14.3.0
⚠ We do not recommend avr-gcc newer than 8. Downgrading to 8.x is recommended.
Ψ Found avrdude version 8.0
Ψ Found dfu-programmer version 0.7.2
Ψ Found dfu-util version 0.11
Ψ Submodules are up to date.
Ψ Submodule status:
Ψ - lib/chibios: 2023-04-15 13:48:04 +0000 --  (11edb16109)
Ψ - lib/chibios-contrib: 2023-07-17 11:39:05 +0200 --  (da78eb37)
Ψ - lib/googletest: 2021-06-11 06:37:43 -0700 --  (e2239ee6)
Ψ - lib/lufa: 2022-08-26 12:09:55 +1000 --  (549b97320)
Ψ - lib/vusb: 2022-06-13 09:18:17 +1000 --  (819dbc1)
Ψ - lib/printf: 2022-06-29 23:59:58 +0300 --  (c2e3b4e)
Ψ - lib/pico-sdk: 2023-02-12 20:19:37 +0100 --  (a3398d8)
Ψ - lib/lvgl: 2022-04-11 04:44:53 -0600 --  (e19410f8)
Ψ QMK is ready to go, but minor problems were found
~/qmk_firmware [:9388622] ❯❯❯ qmk compile -kb framework/ansi -km default
Could not find module appdirs!
Would you like to install the required Python modules? [y/n] y
/nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/bin/python3.12: No module named pip
/home/username/qmk_firmware/lib/python/qmk/decorators.py:20: UserWarning: cli._subcommand has been deprecated, please use cli.subcommand_name to get the subcommand name instead.
  if cli.config_source[cli._subcommand.__name__]['keyboard'] != 'argument':
/home/username/qmk_firmware/lib/python/qmk/decorators.py:40: UserWarning: cli._subcommand has been deprecated, please use cli.subcommand_name to get the subcommand name instead.
  if cli.config_source[cli._subcommand.__name__]['keymap'] != 'argument':
Ψ Compiling keymap with make --jobs=1 framework/ansi:default


QMK Firmware v0.2.9

Please run `/nix/store/bbyp6vkdszn6a14gqnfx8l5j3mhfcnfs-python3-3.12.11/bin/python3.12 -m pip install -r /home/username/qmk_firmware/requirements.txt` to install required python dependencies.
make: *** No rule to make target 'framework/ansi:default'. Stop.
|
| QMK's make format is:
|     make keyboard_folder:keymap_folder[:target]
|
| Where `keyboard_folder` is the path to the keyboard relative to
| `qmk_firmware/keyboards/`, and `keymap_folder` is the name of the
| keymap folder under that board's `keymaps/` directory.
|
| Examples:
|     keyboards/dz60, keyboards/dz60/keymaps/default
|       -> make dz60:default
|       -> qmk compile -kb dz60 -km default
|     keyboards/planck/rev6, keyboards/planck/keymaps/default
|       -> make planck/rev6:default:flash
|       -> qmk flash -kb planck/rev6 -km default
|
ERROR: Cannot run "qmk hello"!

 Please run qmk setup to install all the dependencies QMK requires.

make: *** [Makefile:379: framework/ansi:default] Error 1
```

### Additional context

The behaviour above is unchanged whether `pkgs.python312Packages.pip` is in `environment.systemPackages`.

Possibly related to #134530, but I do not think this is a duplicate.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.807819.e728d7ae4bb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/y4784rb7jaka2j7l3l08pg7c4vns0j8a-nixos-25.05.807819.e728d7ae4bb6/nixos`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/436315
