From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libgphoto2 (aarch64-darwin)
Date: Sun, 02 Aug 2026 15:38:55 +0000
Message-ID: <548457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548457
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run `nix-build -A libgphoto2` on macOS.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/340271015

### Relevant log output

```console
make[3]: Entering directory '/nix/var/nix/builds/nix-19103-4135906336/source/camlibs'
  CC       ax203/la-library.lo
  CC       ax203/la-ax203.lo
  CC       ax203/la-ax203_decode_yuv.lo
  CC       ax203/la-ax203_decode_yuv_delta.lo
  CC       ax203/la-ax203_compress_jpeg.lo
  CC       ax203/la-jpeg_memsrcdest.lo
  CC       ax203/la-tinyjpeg.lo
  CC       ax203/la-jidctflt.lo
  CCLD     ax203.la
Undefined symbols for architecture arm64:
  "_libintl_dgettext", referenced from:
      _camera_summary in la-library.o
      _camera_manual in la-library.o
      _camera_about in la-library.o
      _camera_get_config in la-library.o
      _camera_set_config in la-library.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```

### Additional context

The latest build fails (as in the hydra link), whereas the previous build [here](https://hydra.nixos.org/build/338698534) succeeds.

Looking at the revisions for each, it seems like the diff is about 5k commits, so I haven't been able to bisect the build failure myself. (and I am a bit out of my depth when it comes to linking/executables on macOS), so I haven't been able to locate the exact reason for the build failure.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
[rest elided for irrelevance]

### Notify maintainers

@jcumming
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
GitHub: https://github.com/NixOS/nixpkgs/issues/548457
