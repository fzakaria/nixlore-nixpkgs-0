From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octavePackages.video: octave video package does not install __cap_ffmpeg_wrapper__.oct
Date: Fri, 31 Oct 2025 07:23:49 +0000
Message-ID: <457177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457177
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

octave packages video does most of the implementation in binary module `__cap_ffmpeg_wrapper__.oct` that does not appear in octave env nor in any place in /nix/store when using it with octaveFull.withPackages.

```
cat /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD

autoload ("__octave_video_set_verbosity_level__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__ffmpeg_defines__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__cap_open__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__cap_get_properties__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__cap_grab_frame__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__cap_retrieve_frame__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__cap_close__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__writer_open__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__writer_get_properties__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__writer_write_frame__", "__cap_ffmpeg_wrapper__.oct");
autoload ("__writer_close__", "__cap_ffmpeg_wrapper__.oct");

...

find /nix/store/ "-iname" '__cap_ffmpeg_wrapper__.oct'
...
nothing
```

### Steps to reproduce

install octave with expression
```
octaveFull.withPackages (p: [ p.video ]);
```

### Expected behaviour

video package is usable with binary module built inside store or any other way

### Screenshots

_No response_

### Relevant log output

```console
octave:1> pkg load image
error: package image is not installed
error: called from
    load_packages at line 47 column 7
    pkg at line 639 column 7
octave:2> pkg load video
warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 2 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 3 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 4 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 5 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 6 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 7 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 8 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 9 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 10 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 11 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

warning: autoload: '__cap_ffmpeg_wrapper__.oct' is not an absolute filename
warning: called from
    /nix/store/kp4j281mwp4sppz5bn6f8kn4lmbn2l55-octave-10.1.0-env/share/octave/octave_packages/video-2.1.3/PKG_ADD at line 12 column 1
    load_packages_and_dependencies at line 56 column 5
    load_packages at line 53 column 3
    pkg at line 639 column 7

octave:3>
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.20251027.daf6dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457177
