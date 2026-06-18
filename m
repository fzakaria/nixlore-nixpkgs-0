From: "thibaultmol" <thibaultmol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: voxtype: doesn't include osd
Date: Thu, 18 Jun 2026 19:43:41 +0000
Message-ID: <533080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533080
X-GitHub-Login: thibaultmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Voxtype expects to have either osd-gtk4 or osd-native so maybe adding it to the depandcies of the package would be a good idea (or maybe as an option so people can opt out?)

```bash
voxtype 
2026-06-18T19:26:41.385374Z  INFO Starting voxtype daemon
2026-06-18T19:26:41.499713Z  INFO Audio level socket listening at "/run/user/1000/voxtype/audio.sock"
2026-06-18T19:26:41.499746Z  INFO OSD audio level socket: "/run/user/1000/voxtype/audio.sock"
2026-06-18T19:26:41.499786Z  INFO Output mode: Type
2026-06-18T19:26:41.499790Z  INFO State file: "/run/user/1000/voxtype/state"
2026-06-18T19:26:41.499793Z  INFO Hotkey: SCROLLLOCK
2026-06-18T19:26:41.500133Z  INFO Loading transcription model: parakeet-tdt-0.6b-v3-int8
2026-06-18T19:26:41.500176Z  WARN Could not auto-detect model type from "/home/thibaultmol/.local/share/voxtype/models/parakeet-tdt-0.6b-v3-int8", defaulting to TDT. Set model_type in config to override.
2026-06-18T19:26:41.500181Z  INFO Loading Parakeet Tdt model from "/home/thibaultmol/.local/share/voxtype/models/parakeet-tdt-0.6b-v3-int8"
2026-06-18T19:26:41.500488Z  INFO OSD child started (pid Some(41262))
voxtype-osd: neither 'voxtype-osd-native' nor 'voxtype-osd-gtk4' was found on PATH or next to this binary.

If you built from source, enable at least one OSD feature:
cargo build --release --features osd-gtk4    # GTK4 frontend
cargo build --release --features osd-native  # SCTK + wgpu + egui

If you installed a package, the OSD binaries may be a separate
optional dependency.
2026-06-18T19:26:41.541414Z  INFO OSD child exited: status=exit status: 2 ran_for=3.726347ms
2026-06-18T19:26:42.543105Z  INFO OSD child started (pid Some(41277))
voxtype-osd: neither 'voxtype-osd-native' nor 'voxtype-osd-gtk4' was found on PATH or next to this binary.

If you built from source, enable at least one OSD feature:
cargo build --release --features osd-gtk4    # GTK4 frontend
cargo build --release --features osd-native  # SCTK + wgpu + egui

If you installed a package, the OSD binaries may be a separate
optional dependency.
2026-06-18T19:26:42.544391Z  INFO OSD child exited: status=exit status: 2 ran_for=1.548924ms
2026-06-18T19:26:43.758411Z  INFO Parakeet Tdt model loaded in 2.26s
2026-06-18T19:26:43.758433Z  INFO Model loaded, ready for voice input
2026-06-18T19:26:43.758505Z  INFO Listening for hotkey: SCROLLLOCK (hold to record, release to transcribe)
2026-06-18T19:26:43.758744Z ERROR Hotkey listener error: No keyboard device found in /dev/input/
2026-06-18T19:26:44.545678Z  INFO OSD child started (pid Some(41335))
voxtype-osd: neither 'voxtype-osd-native' nor 'voxtype-osd-gtk4' was found on PATH or next to this binary.

If you built from source, enable at least one OSD feature:
cargo build --release --features osd-gtk4    # GTK4 frontend
cargo build --release --features osd-native  # SCTK + wgpu + egui

If you installed a package, the OSD binaries may be a separate
optional dependency.
2026-06-18T19:26:44.547297Z  INFO OSD child exited: status=exit status: 2 ran_for=1.94676ms
2026-06-18T19:26:44.547309Z ERROR OSD child exited 3 times within 5s. Giving up — check that voxtype-osd-gtk4 (or voxtype-osd-native) is installed and that the [osd] config is valid. The daemon will keep running.
^C2026-06-18T19:28:48.221902Z  INFO Received SIGINT, shutting down...
2026-06-18T19:28:48.221986Z  INFO Daemon stopped


```

### Steps to reproduce

Install voxtype-onnx
go through setup and try to launch it

### Expected behaviour

osd to be working out of the box

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`




### Notify maintainers

@DuskyElf

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533080
