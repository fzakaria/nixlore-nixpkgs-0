From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kodi
Date: Sat, 11 Jul 2026 11:28:58 +0000
Message-ID: <540716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540716
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Kodi fails to build with Nixpkgs @ 0bb7ec54c8483066ec9d7720e780a5caa71f8612

I reproduced this from NixOS 26.05 using a Flake.

I couldn't find a Hydra job for Kodi, is Kodi really not being built by Hydra?

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
/build/source/tools/depends/native/TexturePacker/src/decoder/GifHelper.cpp: In member function 'bool GifHelper::Open(GifFileType*&, void*, InputFunc)':
/build/source/tools/depends/native/TexturePacker/src/decoder/GifHelper.cpp:58:17: error: too few arguments to function 'GifFileType* DGifOpen(void*, InputFunc, int*)'
   58 |   gif = DGifOpen(dataPtr, readFunc);
      |         ~~~~~~~~^~~~~~~~~~~~~~~~~~~
In file included from /build/source/tools/depends/native/TexturePacker/src/decoder/GifHelper.h:23,
                 from /build/source/tools/depends/native/TexturePacker/src/decoder/GifHelper.cpp:21:
/nix/store/59l00g2kyccjpazi8s1170hmbpx4ppmi-giflib-6.1.3/include/gif_lib.h:179:14: note: declared here
  179 | GifFileType *DGifOpen(void *userPtr, InputFunc readFunc,
      |              ^~~~~~~~
/build/source/tools/depends/native/TexturePacker/src/decoder/GifHelper.cpp:60:11: error: 'GifLastError' was not declared in this scope
   60 |     err = GifLastError();
      |           ^~~~~~~~~~~~
/build/source/tools/depends/native/TexturePacker/src/decoder/GifHelper.cpp: In member function 'void GifHelper::Close(GifFileType*)':
/build/source/tools/depends/native/TexturePacker/src/decoder/GifHelper.cpp:79:22: error: too few arguments to function 'int DGifCloseFile(GifFileType*, int*)'
   79 |   err = DGifCloseFile(gif);
      |         ~~~~~~~~~~~~~^~~~~
/nix/store/59l00g2kyccjpazi8s1170hmbpx4ppmi-giflib-6.1.3/include/gif_lib.h:181:5: note: declared here
  181 | int DGifCloseFile(GifFileType *GifFile, int *ErrorCode);
      |     ^~~~~~~~~~~~~
```

### Additional context

Full build logs:
[kodi-build-failure.log](https://github.com/user-attachments/files/29923143/kodi-build-failure.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.05 (Yarara), 26.05.20260626.f65360d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/l5q93x3dwfx3rnf26r1xj2hnfhwcqn8s-source`

### Notify maintainers

@NixOS/kodi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540716
