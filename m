From: "laundmo" <laundmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/esphome: Fails to build device image due to missing `sh` binary
Date: Wed, 11 Nov 2026 20:48:54 +0000
Message-ID: <586902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586902
X-GitHub-Login: laundmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Trying to build a device image using
```yaml
esp32:
  framework:
    type: esp-idf
```
fails with an error, the important line being `ninja: fatal: posix_spawn: No such file or directory` when cmake tries to build a small test project.

### Steps to reproduce

1. Run service with `services.esphome.enable = true;`
2. Visit WebUI
3. Create new device config
4. Make sure the `framework: type: esp-idf` is set  
5. Try building by clicking "Install", opening Advanced, and choosing "Download firmware binary" (This way you dont need an ESP32)
6. Click on "Show details" to view live build log.

### Expected behaviour

Image build completes successfully, preceeding to flash the device or download the flashable file.

### Screenshots

_No response_

### Relevant log output

```console
CMake Error at /var/lib/esphome/.cache/esphome/idf/tools/cmake/3.30.2/share/cmake-3.30/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler
    "/var/lib/esphome/.cache/esphome/idf/tools/riscv32-esp-elf/esp-14.2.0_20260121/riscv32-esp-elf/bin/riscv32-esp-elf-gcc"
  is not able to compile a simple test program.
  It fails with the following output:
    Change Dir: '/var/lib/esphome/.esphome/build/airquality01/build/CMakeFiles/CMakeScratch/TryCompile-yGRcnH'
    Run Build Command(s): /nix/store/36y7wvhzsqi097i2m5b1arz0dgsmxhdc-python3.14-ninja-1.13.2/bin/ninja -v cmTC_8ea8f
    ninja: fatal: posix_spawn: No such file or directory
  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  /var/lib/esphome/.cache/esphome/idf/frameworks/5.5.6/tools/cmake/project.cmake:601 (__project)
  CMakeLists.txt:116 (project)
```

### Additional context

I traced the issue to `sh` using `strace` and looking at `execve` calls happening just before a process exit. The strace command i used is: `sudo nix-shell -p strace --run "strace -f -v -e trace=execve -p $(systemctl show -p MainPID --value esphome.service) 2>&1"`

After realizing this is about `sh` not being a dependency or on `PATH`, i worked around this using the following:
```nix
services.esphome = {
  enable = true;
};
systemd.services.esphome.path = [ pkgs.bashInteractive ];
```
Edit: It seems i originally made some mistake trying to set `systemd.services.esphome.path`, since it didn't seem to affect PATH at all. I then went with a solution based on `symlinkJoin`, which also worked. I just tried `systemd.services.esphome.path` again after someone telling me it definitely should work, and even though i have no clue what i did differently, it worked now.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5, NixOS, 26.11 (Zokor), 26.11.20261107.f4a03c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/02h6ym8j8qvxpjps56n9gx4gxqpg26a0-source`


### Notify maintainers

@oddlama
@hesiod 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586902
