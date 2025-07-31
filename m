From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wyoming: faster-whisper: huggingface fails to download model
Date: Thu, 31 Jul 2025 22:45:55 +0000
Message-ID: <429974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429974
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The wyoming-faster-whisper service seems to fail to download huggingface models on nixos-unstable.

Tracking back to huggingface, it looks like it has a new type of cache folder
https://huggingface.co/docs/huggingface_hub/en/package_reference/environment_variables

I ended up hacking up this workaround locally, but you can probably just set HF_XET_CACHE="/tmp" in the module.
```nix
  systemd.services.wyoming-faster-whisper-whisper = {
    environment = {
      HF_HUB_CACHE = lib.mkForce "/var/cache/wyoming-faster-whisper";
      HF_XET_CACHE = lib.mkForce "/var/cache/wyoming-faster-whisper/xet";
    };
    serviceConfig.CacheDirectory = "wyoming-faster-whisper";
  };
```
### Steps to reproduce
```nix
  services.wyoming.faster-whisper.servers.whisper = {
    enable = true;
    device = "cuda";
    model = "large-v3";
    uri = "tcp://127.0.0.1:28535";
    language = "auto";
  };

```
on nixos-unstable

### Expected behaviour

Service boots properly and downloads the model

### Screenshots

_No response_

### Relevant log output
```console
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:   File "/nix/store/nblhv0ngk37cv01w5yan6xdxgzagrpg0-python3.13-huggingface-hub-0.34.1/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 627, in xet_get
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:     download_files(
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:     ~~~~~~~~~~~~~~^
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:         xet_download_info,
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:         ^^^^^^^^^^^^^^^^^^
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:     ...<3 lines>...
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:         progress_updater=[progress_updater],
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:     )
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]:     ^
Jul 31 18:36:32 brain-ghost wyoming-faster-whisper[4186]: RuntimeError: Data processing error: I/O error: Read-only file system (os error 30)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jade/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jade/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jade/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jade/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4f9qb2n517wwvi6mf7gi0lxfk9jgvvkx-lix-2.91.3/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`

### Notify maintainers

@mweinelt  i think?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429974
