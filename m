From: "majkrzak" <majkrzak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv.composeAndroidPackages: build-tools executables are not exposed
Date: Wed, 01 Oct 2025 17:45:39 +0000
Message-ID: <447792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447792
X-GitHub-Login: majkrzak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`androidenv.composeAndroidPackages` Is not exposing bin files for `build-tools`.

### Steps to reproduce

```  
      android = pkgs.androidenv.composeAndroidPackages {
          platformVersions = [ "36" ];
          buildToolsVersions = [ "36.0.0" ];
        };
```

### Expected behaviour

Bin files are aexposed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Comparing `build-tools` and `platform-tolls`, I see that directory structure is slightly different:

```
/nix/store/54nq3f1g0vi8i28h3h5qraki09yalfyn-android-sdk-build-tools-36.0.0
└── libexec
    └── android-sdk
        ├── build-tools
        │   └── 36.0.0
        │       ├── aapt
        │       ├── aapt2
...
```

```
/nix/store/5qry6n2939q3ncdlqiak9gvijpirm94x-android-sdk-platform-tools-36.0.0
├── bin
│   ├── adb -> ../libexec/android-sdk/platform-tools/adb
│   ├── etc1tool -> ../libexec/android-sdk/platform-tools/etc1tool
│   ├── fastboot -> ../libexec/android-sdk/platform-tools/fastboot
│   ├── hprof-conv -> ../libexec/android-sdk/platform-tools/hprof-conv
│   ├── make_f2fs -> ../libexec/android-sdk/platform-tools/make_f2fs
│   ├── make_f2fs_casefold -> ../libexec/android-sdk/platform-tools/make_f2fs_casefold
│   └── mke2fs -> ../libexec/android-sdk/platform-tools/mke2fs
└── libexec
    └── android-sdk
        └── platform-tools
            ├── adb
            ├── etc1tool
...
```

Also https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/build-tools.nix lacks `bin` linking, comparing to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/platform-tools.nix 

### System metadata

```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4r1chb5ip4hcmzqsgadr26bx96wsz909-nix-info
copying path '/nix/store/4r1chb5ip4hcmzqsgadr26bx96wsz909-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8-arch3-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(majkrzak): `"nixpkgs"`
 - nixpkgs: `/nix/store/xwqpbzrsaksqqvv5yq5ibhp08bl52v1i-nixpkgs/nixpkgs`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/447792
