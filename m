From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webcamoid: "127: unknown error" when trying to install virtual camera
Date: Wed, 08 Jul 2026 09:23:18 +0000
Message-ID: <539522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539522
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Webcamoid can in theory expose a virtual camera (hence it can be used to apply any filter between the real camera and the application using it). It needs a special install step via: main menu (hamburger icon on the left) -> video -> "outputs" tab on the right -> "install".

I do get the download progress and then "install the virtual camera? Yes/No", but when clicking "Yes", I get: a dialog box saying: "Installation failed" "unknown error". The terminal where webcamio is launched gives a bit more info:

```
[2026-07-08 11:13:56.770, Webcamoid, 0x7a7fdcff16c0,  (0)] debug: Executing installer: "/home/moy/.cache/Webcamoid/Webcamoid/akvcam-installer-gui-linux-1.4.0.run"
[2026-07-08 11:13:56.772, Webcamoid, 0x7a7fdcff16c0,  (0)] debug: Failed to run virtual camera installer: 127 : "Unknown error"
```
I suspect that the installer downloaded doesn't have the right dependencies installed (and available from inside webcamoid). I don't know how to access the dependencies available from the webcamoid process, but from a normal shell, I get:

```
$ ldd /home/moy/.cache/Webcamoid/Webcamoid/akvcam-installer-gui-linux-1.4.0.run
	linux-vdso.so.1 (0x000074afff0a9000)
	libutil.so.1 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libutil.so.1 (0x000074afff09c000)
	libz.so.1 => not found
	libbz2.so.1 => not found
	liblzma.so.5 => not found
	libxkbcommon-x11.so.0 => not found
	libxcb-icccm.so.4 => not found
	libxcb-image.so.0 => not found
	libxcb-keysyms.so.1 => not found
	libxcb-randr.so.0 => not found
	libxcb-render-util.so.0 => not found
	libxcb-shm.so.0 => not found
	libxcb-sync.so.1 => not found
	libxcb-xfixes.so.0 => not found
	libxcb-render.so.0 => not found
	libxcb-shape.so.0 => not found
	libxcb-xkb.so.1 => not found
	libxcb.so.1 => not found
	libX11-xcb.so.1 => not found
	libX11.so.6 => not found
	libfreetype.so.6 => not found
	libfontconfig.so.1 => not found
	libdbus-1.so.3 => not found
	libxkbcommon.so.0 => not found
	libresolv.so.2 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libresolv.so.2 (0x000074afff081000)
	libzstd.so.1 => not found
	libdl.so.2 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libdl.so.2 (0x000074afff07a000)
	librt.so.1 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/librt.so.1 (0x000074afff075000)
	libpthread.so.0 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libpthread.so.0 (0x000074afff070000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libm.so.6 (0x000074affef78000)
	libgcc_s.so.1 => /nix/store/aasbksznz37vw5pb26wq86209q5cmza8-xgcc-15.2.0-libgcc/lib/libgcc_s.so.1 (0x000074affef49000)
	libc.so.6 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6 (0x000074affec00000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib64/ld-linux-x86-64.so.2 (0x000074afff0ab000)
```

### Steps to reproduce

```
nix-shell -p webcamoid --run webcamoid
```
and then try to install the virtual camera support as described above.

### Expected behaviour

The virtual camera support should be installed without error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.4193.a50de1b7d8a5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/jhj9l9fs21nldbaylvagn2769wnlwyb8-nixos-26.05/nixos`

### Notify maintainers

@robaca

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539522
