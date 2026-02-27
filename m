From: "dmgnr" <dmgnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dwarfs
Date: Fri, 27 Feb 2026 02:38:34 +0000
Message-ID: <494561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494561
X-GitHub-Login: dmgnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to install package that depends on `dwarfs`, in my case, `gearlever`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322109080

### Relevant log output

```console
error: builder for '/nix/store/4h9jisqcr72g5xvly6cb7nfyac503fgk-dwarfs-0.12.4.drv' failed with exit code 1;
       last 25 log lines:
       >   set the policy and suppress this warning.
       >
       > Call Stack (most recent call first):
       >   folly/CMakeLists.txt:135 (include)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > CMake Error at /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
       >   Could not find a package configuration file provided by "boost_system"
       >   (requested version 1.89.0) with any of the following names:
       >
       >     boost_systemConfig.cmake
       >     boost_system-config.cmake
       >
       >   Add the installation prefix of "boost_system" to CMAKE_PREFIX_PATH or set
       >   "boost_system_DIR" to a directory containing one of the above files.  If
       >   "boost_system" provides a separate development package or SDK, be sure it
       >   has been installed.
       > Call Stack (most recent call first):
       >   /nix/store/adv73gqmglkg48w5ql70s778ba6wpbs4-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
       >   /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
       >   folly/CMake/folly-deps.cmake:38 (find_package)
       >   folly/CMakeLists.txt:135 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
        nix log /nix/store/4h9jisqcr72g5xvly6cb7nfyac503fgk-dwarfs-0.12.4.drv
error: 1 dependencies of derivation '/nix/store/56xl0qllnnxzvggx3yh3d6qp015piycs-gearlever-3.4.7.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260211.ec7c70d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/0hxg06dwld1rqiyn16hg01vpk8hbqvc8-source`

### Notify maintainers

@luftmensch-luftmensch 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494561
