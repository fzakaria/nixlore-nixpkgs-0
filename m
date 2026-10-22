From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: squeekboard
Date: Thu, 22 Oct 2026 00:58:51 +0000
Message-ID: <577146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577146
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

add `squeekboard` to profile

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349770793

### Relevant log output
```console
error: Cannot build '/nix/store/0z38ggq2igr64npqbsgfsq8wlrg5vqz4-squeekboard-1.43.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9bxn1ykd93f8vqrfgmfd44xvfg1q9hn9-squeekboard-1.43.1
       Last 25 log lines:
       >    |         ^^^^^^^^^^^^^^^^^^
       >    |
       >    = note: expected `unsafe extern "C" fn(i32) -> i32` (for the current target)
       >            found    `unsafe extern "C" fn(u32)`
       >    = help: either fix the signature or remove any attributes like `#[unsafe(no_mangle)]`, `#[unsafe(export_name = "close")]`, or `#[link_name = "close"]`
       >    = note: `#[deny(invalid_runtime_symbol_definitions)]` on by default
       >
       > warning: `rs` (lib) generated 22 warnings
       > error: could not compile `rs` (lib) due to 1 previous error; 22 warnings emitted
       > Traceback (most recent call last):
       >   File "/build/source/cargo_build.py", line 37, in <module>
       >     subprocess.run(['sh', "{}/cargo.sh".format(source_dir.as_posix()), 'build']
       >     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >         + args,
       >         ^^^^^^^
       >         check=True)
       >         ^^^^^^^^^^^
       >   File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/subprocess.py", line 578, in run
       >     raise CalledProcessError(retcode, process.args,
       >                              output=stdout, stderr=stderr)
       > subprocess.CalledProcessError: Command '['sh', '/build/source/cargo.sh', 'build', '--lib', '--features', 'zbus_v1_5,clap_v4']' returned non-zero exit status 101.
       > [90/93] Compiling C object src/squeekboard.p/server-main.c.o
       > FAILED: [code=1] src/librs.a
       > /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 /build/source/cargo_build.py src/librs.a --lib --features zbus_v1_5,clap_v4
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/0z38ggq2igr64npqbsgfsq8wlrg5vqz4-squeekboard-1.43.1.drv
error: Cannot build '/nix/store/hkm4kkm61k5wpdw339cy7wy3n261lnqg-mobi.phosh.OSK.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xxpaaygsrck8yzx23pvirzi105a1zf9b-mobi.phosh.OSK.service
error: Cannot build '/nix/store/w5drk4m4kfzca29haymb779blb892qj9-sm.puri.OSK0.desktop.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zw09jvw4afnhbk7iy53r7gkfn17p0gxx-sm.puri.OSK0.desktop
error: Cannot build '/nix/store/6m64pphjksh93k1vp453qqx89rwrq6l4-home-manager-files.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zca719vb5mk55pdgig3nb4l0a72li0yx-home-manager-files
error: Cannot build '/nix/store/kg30d5fgr4pbs71j0b1xw9nfqi211zli-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/51wmks735rx04bym1vhbhpsb4x94dkln-home-manager-path
error: Cannot build '/nix/store/23bxqkkkvzm8vi5hl6ccdqh2ql6gp8il-sm.puri.OSK0.desktop-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/971zaar8msnimwgxwdg56pkp6cn17z4a-sm.puri.OSK0.desktop-fish-completions
error: Cannot build '/nix/store/12zrqydl61anasbd2h7dnccky51hixdg-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s1i9bivdsd3f8pg28c6lqkbx30mx4x0i-home-manager-generation
error: Cannot build '/nix/store/735xlz8ljc45yjm6mh2373q6bdlhj8mh-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b6w23c7y3330jf7xzl0as96f4mnj383p-user-environment
error: Cannot build '/nix/store/hzz94p9xsmlpm0r3s1jklm6k72zkrj01-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kgyaz707qpgncwapqyms2bzkq607zgca-etc
error: Cannot build '/nix/store/hpaw4hk1ax57y91hxn6h0anchm0ry00w-nixos-system-arthur-26.11.20261020.5adc508.drv'.
       Reason: 1 dependency failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.13, Guix System, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.8`

### Notify maintainers

@Artturin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577146
