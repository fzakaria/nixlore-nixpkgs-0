From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: inkscape
Date: Sun, 03 May 2026 18:53:02 +0000
Message-ID: <516192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516192
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build inkscape `/nix/store/szsxxh1pabkbyj6gw1748i2ikwbyllgx-inkscape-1.4.3.drv`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327019271

### Relevant log output

```console
FAILED: [code=1] src/CMakeFiles/inkscape_base.dir/extension/execution-env.cpp.o
/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_FILESYSTEM_DYN_LINK ->
In file included from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/ext/string_conversions.h:47,
                 from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.h:4444,
                 from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/string:56,
                 from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/bits/locale_classes.h:42,
                 from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/bits/ios_base.h:43,
                 from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/streambuf:45,
                 from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/bits/streambuf_iterator.h:37,
                 from /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/iterator:68,
                 from /nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/ustring.h:25,
                 from /nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/timeval.h:23,
                 from /nix/store/zwmjldg8dwxp0y3nndgcr4y00kzndwzj-glibmm-2.66.8-dev/include/glibmm-2.4/glibmm/main.h:22,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/extension/execution-env.h:14,
                 from /build/inkscape-1.4.3_2025-12-25_0d15f75042/src/extension/execution-env.cpp:12:
/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/cstdio:109:18: error: expected unqualified-id before ';' token
  109 |   using ::fgetpos;
      |
```

### Additional context

Hydra is building a version of inkscape with a different hash

### System metadata

fetching path input 'path:/nix/store/kfh37iknw3lwgvzwss93zdpfkvvig0k0-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260119.27b5557`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/das-raff/.config/nix/nix.conf:/nix/store/0kigk3p07ihzlnm0picrm4j7kipk33z8-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/das-raff/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/das-raff/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/das-raff/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hz1f5nibclwljprc90zjb8rk42hjmh2z-lix-2.93.3/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/kfh37iknw3lwgvzwss93zdpfkvvig0k0-source`

### Notify maintainers

@jtojnar @x123 @Luflosi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516192
