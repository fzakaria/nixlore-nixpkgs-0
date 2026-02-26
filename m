From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stuntrally
Date: Thu, 26 Feb 2026 06:34:26 +0000
Message-ID: <494254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494254
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix shell nixpkgs#stuntrally

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/322496670

### Relevant log output

```console
nix shell nixpkgs#stuntrally
error: builder for '/nix/store/vc7mzagzq9amxxi9qv2036gzycvma0xg-stuntrally-3.3.drv' failed with exit code 1;
       last 25 log lines:
       > -- Using 'Vorbis' system library (Found by pkg_config)
       > -- Added inteface Vorbis::vorbis /nix/store/ajkhiam7d0a87rqamygngh1pm47lh9yz-libvorbis-1.3.7-dev/include /nix/store/az1pa3jvrpscbwd1r1giwiyjccqw9bg3-enet-1.3.18/lib/libenet.so;/nix/store/bcpl8i3kaivfkdgl3fk9q83qb7wx6075-libvorbis-1.3.7/lib/libvorbis.so
       > -- Checking for module 'vorbisfile >= 1.2'
       > --   Found vorbisfile, version 1.3.7
       > -- Using 'Vorbisfile' system library (Found by pkg_config)
       > -- Added inteface Vorbis::vorbisfile /nix/store/ajkhiam7d0a87rqamygngh1pm47lh9yz-libvorbis-1.3.7-dev/include /nix/store/az1pa3jvrpscbwd1r1giwiyjccqw9bg3-enet-1.3.18/lib/libenet.so;/nix/store/bcpl8i3kaivfkdgl3fk9q83qb7wx6075-libvorbis-1.3.7/lib/libvorbis.so;/nix/store/bcpl8i3kaivfkdgl3fk9q83qb7wx6075-libvorbis-1.3.7/lib/libvorbisfile.so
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
       >   CMake/AddMissingTargets.cmake:2 (find_package)
       >   CMake/DependenciesConfig.cmake:20 (include)
       >   CMakeLists.txt:77 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/vc7mzagzq9amxxi9qv2036gzycvma0xg-stuntrally-3.3.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3-cachyos, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/l759fznhh6v9k52ajyfbzj74zrlxs4im-plasma-workspace-6.6.0/etc/xdg/nix/nix.conf:/nix/store/0bwqg1i4lr06kyzc5masia75hfialfin-kglobalacceld-6.6.0/etc/xdg/nix/nix.conf:/nix/store/vwpccqcf5irvhyvnbcdpjag6gf7zhdb6-baloo-6.23.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4zjd1c1y99a9fzbfqg3i52b4m2q5qpa7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/vnbbqx30739nx76wdvz6sd0kvbjdy34b-nixpkgs-patched`



### Notify maintainers

@pSub @marcin-serwin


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
GitHub: https://github.com/NixOS/nixpkgs/issues/494254
