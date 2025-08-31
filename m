From: "chachoCL" <chachoCL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: termius
Date: Sun, 31 Aug 2025 00:04:32 +0000
Message-ID: <438763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438763
X-GitHub-Login: chachoCL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

add termius to environment.systemPackages

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/i4zny8k55ik1fjinx5ay0wxwgcf0sc14-termius-9.28.0.drv' failed with exit code 1;
       last 25 log lines:
       >     libfido2.so.1 -> found: /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/resources/app.asar.unpacked/node_modules/@termius/libfido2/linux-x64
       > setting RPATH to: /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/resources/app.asar.unpacked/node_modules/@termius/libfido2/linux-x64
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/resources/app.asar.unpacked/node_modules/@termius/libfido2/linux-x64/libcrypto.so.1.1
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/resources/app.asar.unpacked/node_modules/@termius/keytar/linux-x64/keytar.node
       >     libsecret-1.so.0 -> found: /nix/store/hkzagavdc9qpivb4628rd2lgsprc8jm8-libsecret-0.21.7/lib
       >     libgio-2.0.so.0 -> found: /nix/store/9151j4k3hwgj35bdz7va4bmlvgpa4pdm-glib-2.84.3/lib
       >     libgobject-2.0.so.0 -> found: /nix/store/9151j4k3hwgj35bdz7va4bmlvgpa4pdm-glib-2.84.3/lib
       >     libglib-2.0.so.0 -> found: /nix/store/9151j4k3hwgj35bdz7va4bmlvgpa4pdm-glib-2.84.3/lib
       >     libstdc++.so.6 -> found: /nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/yn88qvq7iwz2mx4xic2dk3p59ah64bap-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/hkzagavdc9qpivb4628rd2lgsprc8jm8-libsecret-0.21.7/lib:/nix/store/9151j4k3hwgj35bdz7va4bmlvgpa4pdm-glib-2.84.3/lib:/nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib:/nix/store/yn88qvq7iwz2mx4xic2dk3p59ah64bap-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/resources/app.asar.unpacked/node_modules/@termius/mosh/linux-x64/moshclient.node
       >     libz.so.1 -> found: /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/resources/app.asar.unpacked/node_modules/@termius/libfido2/linux-x64
       > setting RPATH to: /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/resources/app.asar.unpacked/node_modules/@termius/libfido2/linux-x64
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/lib/x86_64-linux-gnu/libkeyutils.so.1.5
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/lib/x86_64-linux-gnu/libdbus-1.so.3.19.4
       >     libsystemd.so.0 -> found: /nix/store/x2dhq7nb43xv2c3hh8y7g4bkdzndy7av-systemd-minimal-257.7/lib
       > setting RPATH to: /nix/store/x2dhq7nb43xv2c3hh8y7g4bkdzndy7av-systemd-minimal-257.7/lib
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/lib/x86_64-linux-gnu/libcom_err.so.2.1
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/lib/x86_64-linux-gnu/libexpat.so.1.6.7
       > searching for dependencies of /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/lib/x86_64-linux-gnu/libbsd.so.0.8.7
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libsqlite3.so.0 wanted by /nix/store/fz312ml05h5lag0s5970zxar2y9950z0-termius-9.28.0/opt/termius/usr/lib/x86_64-linux-gnu/nss/libsoftokn3.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/i4zny8k55ik1fjinx5ay0wxwgcf0sc14-termius-9.28.0.drv
error: 1 dependencies of derivation '/nix/store/br1gbhs9lybi65h4zzjk1bc2dc6q919l-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dmqi6f2pf6r5gn4jx1akay5gg9jnjhy5-nixos-system-nixos-25.11.20250830.d7600c7.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/jose/.dotfiles#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250830.d7600c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/8ly89qdcjh6pb5xamvq4vrzqnifwshn3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438763
