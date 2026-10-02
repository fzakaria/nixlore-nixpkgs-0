From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdbuspp
Date: Fri, 02 Oct 2026 00:06:32 +0000
Message-ID: <569240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569240
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build a dependent package like openvpn

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347320902

### Relevant log output
```console
FAILED: [code=1] libgdbuspp.so.3.p/gdbuspp_object_path.cpp.o 
g++ -Ilibgdbuspp.so.3.p -I. -I.. -I/nix/store/jipb8y1xzhxjga5iccw8jmas0bc0px47-glib-2.88.3-dev/include/glib-2.0 -I/nix/store/3dkchpfn8r3ipsccl1001xhcl5smfjdx-glib-2.88.3/lib/glib-2.0/include -I/nix/store/jipb8y1xzhxjga5iccw8jmas0bc0px47-glib-2.88.3-dev/include -I/nix/store/jipb8y1xzhxjga5iccw8jmas0bc0px47-glib-2.88.3-dev/include/gio-unix-2.0 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Werror -std=c++17 -fPIC -pthread -MD -MQ libgdbuspp.so.3.p/gdbuspp_object_path.cpp.o -MF libgdbuspp.so.3.p/gdbuspp_object_path.cpp.o.d -o libgdbuspp.so.3.p/gdbuspp_object_path.cpp.o -c ../gdbuspp/object/path.cpp
../gdbuspp/object/path.cpp: In constructor 'DBus::Object::Path::Path(const char*)':
../gdbuspp/object/path.cpp:28:35: error: '<unknown>' may be used uninitialized [-Werror=maybe-uninitialized]
   28 |     : std::string(process_str(str))
      |                                   ^
../gdbuspp/object/path.cpp:45:19: note: by argument 1 of type 'const DBus::Object::Path*' to 'const std::string DBus::Object::Path::process_str(const char*) const' declared here
   45 | const std::string Path::process_str(const char *str) const
      |                   ^~~~
cc1plus: all warnings being treated as errors
[19/67] Compiling C++ object libgdbuspp.so.3.p/gdbuspp_object_property.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

Likely GCC 16 introducing a warning that is being made into an error by Werror. Upstream says this is fixed in a newer version which also introduces other breaking changes.

https://codeberg.org/OpenVPN/gdbuspp/issues/5

### System metadata

System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sohamg/.config/nix/nix.conf:/home/sohamg/.config/kdedefaults/nix/nix.conf:/nix/store/fwlskp9dkm6m2m2qs9njsv2g7angja2x-plasma-workspace-6.7.5/etc/xdg/nix/nix.conf:/nix/store/68ij85fj7pszml1j9ffkzqrd61zymb8x-kglobalacceld-6.7.5/etc/xdg/nix/nix.conf:/nix/store/kqxp4vlk8y3z388cikhia6w4pd84zi3r-baloo-6.30.0/etc/xdg/nix/nix.conf:/home/sohamg/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/sohamg/.guix-home/profile/etc/xdg/nix/nix.conf:/home/sohamg/.guix-profile/etc/xdg/nix/nix.conf:/home/sohamg/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/sohamg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sohamg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sohamg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/g2wd9vpf1n0jnkqrhv61f1sxmijw94r8-lix-2.95.2/share`
 - nixpkgs: `/etc/nix/path/nixpkgs`

### Notify maintainers

@JarvisCraft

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569240
