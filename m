From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.mpv
Date: Fri, 26 Jun 2026 14:16:12 +0000
Message-ID: <535692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535692
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build [cine](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ci/cine/package.nix)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/333214515

### Relevant log output
```console
=================================== FAILURES ===================================
______________ RegressionTests.test_wait_for_property_concurrency ______________

self = <tests.test_mpv.RegressionTests testMethod=test_wait_for_property_concurrency>

    def test_wait_for_property_concurrency(self):
        players = [mpv.MPV(vo=testvo, loglevel='debug', log_handler=timed_print()) for i in range(2)]
        try:
            for _ in range(150):
                for player in players:
                    player.loadfile('tests/test.webm', loop='inf')
                for player in players:
                    player.wait_for_property('seekable')
                for player in players:
>                   player.seek(0, reference='absolute', precision='exact')

tests/test_mpv.py:933: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
mpv.py:1264: in seek
    self.command('seek', amount, reference, precision)
mpv.py:1257: in command
    _mpv_command_node(self.handle, ppointer, out)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

kls = <class 'mpv.ErrorCode'>, ec = -12
func = <_FuncPtr object at 0x7ffff62bb410>
args = ((<MpvHandle object at 0x7fffdc47ab50>, <mpv.LP_MpvNode object at 0x7fffdc4c9c50>, <mpv.LP_MpvNode object at 0x7fffdc4ca550>),)
ex = SystemError('Error running mpv command', -12, (<MpvHandle object at 0x7fffdc47ab50>, <mpv.LP_MpvNode object at 0x7fffdc4c9c50>, <mpv.LP_MpvNode object at 0x7fffdc4ca550>))

    @classmethod
    def raise_for_ec(kls, ec, func, *args):
        ex = kls.exception_for_ec(ec, *args)
        if ex:
>           raise ex
E           SystemError: ('Error running mpv command', -12, (<MpvHandle object at 0x7fffdc47ab50>, <mpv.LP_MpvNode object at 0x7fffdc4c9c50>, <mpv.LP_MpvNode object at 0x7fffdc4ca550>))

mpv.py:162: SystemError
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11pre1017464.567a49d1913c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/bng9xs994bhn4116hdnd5dkhf3asnrlv-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/js1hn0qgs8mn8cj803v5zfaw0qndf49v-lix-2.95.2/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@onny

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535692
