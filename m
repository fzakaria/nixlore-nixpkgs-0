From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bruno / bruno-cli: unnecessary dev packages pulled
Date: Wed, 29 Apr 2026 21:19:49 +0000
Message-ID: <514862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514862
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

lots of development header packages are pulled by a single node_module dependency: canvas. e.g. https://github.com/NixOS/nixpkgs/pull/514804 has been filed, but this is a general issue and the make files around canvas should / must get removed. I dont have the expertise here to judge

### Steps to reproduce

e.g., but not limited:
```
130 root@fd7b4090e265 ..kyhv6058c9qaggajimsvf-bruno-cli-2.14.2 # rg pango-1.57.0-dev .
./lib/node_modules/usebruno/node_modules/canvas/build/canvas.target.mk
52:     -I/nix/store/bnx46k5y38sgm71nzdi7sg2a780aawss-pango-1.57.0-dev/include/pango-1.0 \
103:    -I/nix/store/bnx46k5y38sgm71nzdi7sg2a780aawss-pango-1.57.0-dev/include/pango-1.0 \
rg pango-1.57.0-dev .  0.26s user 6.18s system 398% cpu 1.616 total
root@fd7b4090e265 ..kyhv6058c9qaggajimsvf-bruno-cli-2.14.2 # rg cairo-1.18.4-dev .
./lib/node_modules/usebruno/node_modules/canvas/build/canvas.target.mk
48:     -I/nix/store/z2i9i0saxqrgq1an5qa4ifl236bzhvw0-cairo-1.18.4-dev/include/cairo \
99:     -I/nix/store/z2i9i0saxqrgq1an5qa4ifl236bzhvw0-cairo-1.18.4-dev/include/cairo \
root@fd7b4090e265 ..kyhv6058c9qaggajimsvf-bruno-cli-2.14.2 # rg nodejs-22.22.2-source .
./lib/node_modules/usebruno/node_modules/canvas/build/config.gypi
480:    "nodedir": "/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source",

./lib/node_modules/usebruno/node_modules/canvas/build/canvas.target.mk
40:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/include/node \
41:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/src \
42:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/openssl/config \
43:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/openssl/openssl/include \
44:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/uv/include \
45:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/zlib \
46:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/v8/include \
91:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/include/node \
92:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/src \
93:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/openssl/config \
94:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/openssl/openssl/include \
95:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/uv/include \
96:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/zlib \
97:     -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/deps/v8/include \

./lib/node_modules/usebruno/node_modules/canvas/build/Makefile
346:cmd_regen_makefile = cd $(srcdir); /nix/store/qbj1w0y8ilv183jhdv2ws6dfhzph680p-nodejs-22.22.2/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py -fmake --ignore-environment "-Dlibrary=shared_library" "-Dvisibility=default" "-Dnode_root_dir=/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source" "-Dnode_gyp_dir=/nix/store/qbj1w0y8ilv183jhdv2ws6dfhzph680p-nodejs-22.22.2/lib/node_modules/npm/node_modules/node-gyp" "-Dnode_lib_file=/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/$(Configuration)/node.lib" "-Dmodule_root_dir=/build/source/node_modules/canvas" "-Dnode_engine=v8" "--depth=." "-Goutput_dir=." "--generator-output=build" -I/build/source/node_modules/canvas/build/config.gypi -I/nix/store/qbj1w0y8ilv183jhdv2ws6dfhzph680p-nodejs-22.22.2/lib/node_modules/npm/node_modules/node-gyp/addon.gypi -I/nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/common.gypi "--toplevel-dir=." binding.gyp
347:Makefile: $(srcdir)/../../../../nix/store/b0052ydvs98nngnm42311vair73sh3ni-nodejs-22.22.2-source/common.gypi $(srcdir)/../../../../nix/store/qbj1w0y8ilv183jhdv2ws6dfhzph680p-nodejs-22.22.2/lib/node_modules/npm/node_modules/node-gyp/addon.gypi $(srcdir)/binding.gyp $(srcdir)/build/config.gypi

```
### Expected behaviour

no 1,5 GB size, no dev packages

### Screenshots

https://github.com/user-attachments/assets/77e609a1-bdf9-4158-bfdf-e942ad68514d

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

x86 linux

### Notify maintainers

@gepbird
@kashw2
@lucasew
@mattpolzin
@redyf
@starsep
@water-sucks

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514862
