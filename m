From: "nficca" <nficca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: t3code: voice input fails because speech libraries cannot find libstdc++.so.6
Date: Mon, 16 Nov 2026 18:15:58 +0000
Message-ID: <589114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589114
X-GitHub-Login: nficca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Voice input in `t3code-desktop` always fails with "Voice input failed". The local speech worker loads `koffi.node` and `libtranscribe.so` from `@transcribe-cpp/linux-x64-cpu-vulkan`. Neither has a RUNPATH to `libstdc++`, and Electron does not provide it, so `dlopen` fails. `libggml-vulkan.so` also cannot find `libvulkan.so.1`.

This is the same failure that #569702 fixed for `node-pty`'s `pty.node`.

### Steps to reproduce

1. Install `t3code` and open `t3code-desktop`.
2. In the composer, click the microphone button ("Start voice input").
3. In "Set up voice input", pick any local model under "Model" and click "Download model".
4. Click "Start dictating" and speak.
5. The composer shows "Voice input failed".
6. `~/.t3/userdata/logs/server.trace.ndjson` shows the `libstdc++.so.6` error below.

To see the missing libraries without running the app, build the reproducer below and run:
```console
$ find result/libexec/t3code/node_modules/.pnpm \
    -path '*/@koromix/koffi-linux-*/linux_*/koffi.node' \
    -o -path '*/@transcribe-cpp/linux-*/*.so' \
  | xargs ldd 2>/dev/null | grep 'not found' | sort | uniq -c
     37 	libstdc++.so.6 => not found
      1 	libvulkan.so.1 => not found
```
### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/5d2b81a7a3be3e2f832879028e4d60abbf58e9a0";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.t3code.unwrapped;
    };
}
```
### Expected behaviour

Voice input transcribes speech with the local model.

### Screenshots

https://github.com/user-attachments/assets/aec70bba-62d8-437a-97f6-60286269deec

### Relevant log output
```console
SpeechOperationError: Environment speech streaming transcription failed.
    at speechError (file:///nix/store/5kfpx96ppz95dvz21xmawjn04g0dimk3-t3code-unwrapped-0.1.8/libexec/t3code/apps/server/dist/server-DVsHw0i2.mjs:33627:75)
    ...
  [cause]: Error: Error: libstdc++.so.6: cannot open shared object file: No such file or directory
      at process.func [as dlopen] (node:electron/js2c/node_init:1:3581)
      ...
      at Object.<anonymous> (/nix/store/5kfpx96ppz95dvz21xmawjn04g0dimk3-t3code-unwrapped-0.1.8/libexec/t3code/node_modules/.pnpm/@koromix+koffi-linux-x64@3.3.6/node_modules/@koromix/koffi-linux-x64/index.js:188:24)
      ...
      at ChildProcess.<anonymous> (file:///nix/store/5kfpx96ppz95dvz21xmawjn04g0dimk3-t3code-unwrapped-0.1.8/libexec/t3code/apps/server/dist/native-BNu4qZOv.mjs:482:24)
```
### Additional context

Locally, adding `stdenv.cc.cc.lib` and `vulkan-loader` to the RUNPATH of these files in `postFixup` fixes it. After the change, every file resolves all of its libraries, and `koffi.load()` of `libtranscribe.so` succeeds under the package's Electron:
```nix
for library in $(find "$out"/libexec/t3code/node_modules/.pnpm \
    -path '*/@koromix/koffi-linux-*/linux_*/koffi.node' \
    -o -path '*/@transcribe-cpp/linux-*/*.so'); do
  patchelf --add-rpath ${lib.makeLibraryPath [ stdenv.cc.cc.lib vulkan-loader ]} "$library"
done
```
I used Claude Code (Claude Opus 5.5) to find the cause in the logs, write the reproducer and the patch, and draft this report. I reviewed the report and ran the reproducer and the patched package myself.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.117, NixOS, 26.11 (Zokor), 26.11.20261114.5d2b81a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/xxf7z4ziia7hlfbccd7xk4fc5qx2mvi2-source`

### Notify maintainers

@0x4bs3nt @iamanaws @qweered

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
GitHub: https://github.com/NixOS/nixpkgs/issues/589114
