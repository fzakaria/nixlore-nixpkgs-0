From: "ihin7" <ihin7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shotcut: intermittent SIGSEGV / gflags duplicate flag registration crash (frei0r facedetect + mlt libmltopencv)
Date: Fri, 11 Sep 2026 09:02:33 +0000
Message-ID: <562218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562218
X-GitHub-Login: ihin7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`shotcut` crashes intermittently (SIGSEGV) or fails to start cleanly on 
x86_64-linux due to a duplicate glog/gflags flag registration conflict. 
Two independent components in the dependency chain each pull in their 
own copy of `libglog`/`libabsl_*` via OpenCV's DNN module:

1. `frei0r` (pname `frei0r-plugins`) builds its OpenCV-based plugins 
   (`facedetect.so`, `facebl0r.so`) against `opencv` 4.13.0.
2. `mlt`'s own native `libmltopencv.so` module independently links 
   against the same `opencv`.

Both get dlopen'd unconditionally at MLT startup (`mlt_repository_init` 
enumerates all modules in `mlt-7/` and all frei0r plugins in 
`frei0r-1/`, regardless of whether they're used). Depending on ASLR 
layout at each run, this either:

- crashes with SIGSEGV during glog's static initializer 
  (`_GLOBAL__sub_I_flags.cc`, `RegisterCommandLineFlag`), or
- fails cleanly with:

ERROR: something wrong with flag 'timestamp_in_logfile_name' in file
'/build/source/src/flags.cc'. One possibility: file
'/build/source/src/flags.cc' is being linked both statically and
dynamically into this executable.

### Steps to reproduce

1. Install `shotcut` from nixpkgs (tested with `shotcut-26.2.26`, 
   `mlt-7.38.0`, `opencv-4.13.0`, `frei0r-plugins-2.5.1`)
2. Run `shotcut` from a terminal
3. Observe intermittent SIGSEGV or the flags.cc error above 
   (run several times in a loop to see both outcomes — it's 
   non-deterministic based on ASLR):
```bash
   for i in 1 2 3 4 5; do shotcut; echo "Run $i: $?"; done
```


### Expected behaviour

Shotcut starts reliably without crashing.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- `strace -f -e trace=openat` confirms both `facedetect.so` and 
  `libmltopencv.so` independently load `libopencv_dnn*.so.413`, which 
  pulls in `libglog.so.2` and `libabsl_*.so.2601.0.0` from `abseil-cpp`.
- This is the same class of bug reported for Kdenlive on Arch/CachyOS 
  (facebl0r.so crashes, fixed by removing/downgrading frei0r-plugins) 
  and older Shotcut builds on macOS — not NixOS-specific in origin, 
  but nixpkgs currently ships a combination where both conflicting 
  paths are active by default.
- systemd coredump available on request (~5.2M compressed), shows 
  crash in `__strcmp_avx2` called from 
  `google::(anonymous namespace)::RegisterCommandLineFlag` during 
  `dlopen()` of `facedetect.so` via `mlt_register` → 
  `mlt_repository_init` → `Mlt::Factory::init`.


### Workaround found

Overriding `frei0r` to build with `-DWITHOUT_OPENCV=ON` (removing 
`facedetect.so`/`facebl0r.so`) AND setting 
`MLT_REPOSITORY_DENY=libmltopencv` for the shotcut binary avoids the 
crash entirely, since neither conflicting glog/gflags source gets 
loaded anymore:

```nix
nixpkgs.overlays = [
  (final: prev: {
    frei0r = prev.frei0r.overrideAttrs (old: {
      cmakeFlags = (old.cmakeFlags or []) ++ [ "-DWITHOUT_OPENCV=ON" ];
    });
  })
];
```

plus wrapping `shotcut` with `MLT_REPOSITORY_DENY=libmltopencv`.

### System metadata

system: "x86_64-linux"
host os: Linux 6.18.50, NixOS, 26.05 (Yarara), 26.05.9498.d58a46e3bc02
multi-user?: yes
sandbox: yes
version: nix-env (Nix) 2.34.8
channels(root): "nixos-26.05"
nixpkgs: /nix/store/h1ivyq8grzxr5c2qis8jrflpadzgcrd4-nixos-26.05/nixos

---

*This report was drafted with AI assistance (Claude) based on manual 
debugging and testing performed by the reporter.*

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/562218
