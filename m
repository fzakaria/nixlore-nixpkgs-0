From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura: compile error on aarch64-darwin
Date: Wed, 29 Apr 2026 13:40:05 +0000
Message-ID: <514738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514738
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

on master (04b0ec1e5baf4cd47dc9dc8c46e9ed8315da2451) zathura doesn't build on aarch64-darwin. Error:

```
error: Cannot build '/nix/store/7jsh70f7mbs80f30pi4q4siaiw7j7g64-appstream-1.1.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1jlbjczcpdm946m8fadq2rm5ifp796ia-appstream-1.1.2-installedTests
         /nix/store/67l92bqbwkv6vk3ds9snzfa1579rv865-appstream-1.1.2-dev
         /nix/store/mlkzrfsmp3nn5bazb0njaqzkpm2npww7-appstream-1.1.2
       Last 25 log lines:
       > [75/193] Compiling C object src/libappstream.5.dylib.p/as-video.c.o
       > [76/193] Compiling C object compose/libappstream-compose.0.dylib.p/meson-generated_.._.._src_as-enum-types.c.o
       > [77/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-directory-unit.c.o
       > [78/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-hint.c.o
       > [79/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-hint-tags.c.o
       > [80/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-font.c.o
       > [81/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-globals.c.o
       > [82/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-canvas.c.o
       > [83/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-icon-policy.c.o
       > [84/193] Compiling C object src/libappstream.5.dylib.p/as-validator.c.o
       > [85/193] Linking target src/libappstream.5.dylib
       > FAILED: [code=1] src/libappstream.5.dylib
       > clang  -o src/libappstream.5.dylib src/libappstream.5.dylib.p/meson-generated_.._as-resources.c.o src/libappstream.5.dylib.p/meson-generated_.._as-enum-types.c.o src/libappstream.5.dylib.p/as-utils.c.o src/libappstream.5.dylib.p/as-cache.c.o src/libappstream.5.dylib.p/as-curl.c.o src/libappstream.5.dylib.p/as-desktop-entry.c.o src/libappstream.5.dylib.p/as-distro-extras.c.o src/libappstream.5.dylib.p/as-file-monitor.c.o src/libappstream.5.dylib.p/as-news-convert.c.o src/libappstream.5.dylib.p/as-profile.c.o src/libappstream.5.dylib.p/as-stemmer.c.o src/libappstream.5.dylib.p/as-tag.c.o src/libappstream.5.dylib.p/as-xml.c.o src/libappstream.5.dylib.p/as-yaml.c.o src/libappstream.5.dylib.p/as-zstd-decompressor.c.o src/libappstream.5.dylib.p/as-agreement.c.o src/libappstream.5.dylib.p/as-agreement-section.c.o src/libappstream.5.dylib.p/as-artifact.c.o src/libappstream.5.dylib.p/as-branding.c.o src/libappstream.5.dylib.p/as-bundle.c.o src/libappstream.5.dylib.p/as-category.c.o src/libappstream.5.dylib.p/as-checksum.c.o src/libappstream.5.dylib.p/as-component.c.o src/libappstream.5.dylib.p/as-component-box.c.o src/libappstream.5.dylib.p/as-content-rating.c.o src/libappstream.5.dylib.p/as-context.c.o src/libappstream.5.dylib.p/as-developer.c.o src/libappstream.5.dylib.p/as-icon.c.o src/libappstream.5.dylib.p/as-image.c.o src/libappstream.5.dylib.p/as-issue.c.o src/libappstream.5.dylib.p/as-launchable.c.o src/libappstream.5.dylib.p/as-metadata.c.o src/libappstream.5.dylib.p/as-pool.c.o src/libappstream.5.dylib.p/as-provided.c.o src/libappstream.5.dylib.p/as-reference.c.o src/libappstream.5.dylib.p/as-relation.c.o src/libappstream.5.dylib.p/as-relation-check-result.c.o src/libappstream.5.dylib.p/as-release.c.o src/libappstream.5.dylib.p/as-release-list.c.o src/libappstream.5.dylib.p/as-review.c.o src/libappstream.5.dylib.p/as-screenshot.c.o src/libappstream.5.dylib.p/as-spdx.c.o src/libappstream.5.dylib.p/as-suggested.c.o src/libappstream.5.dylib.p/as-system-info.c.o src/libappstream.5.dylib.p/as-translation.c.o src/libappstream.5.dylib.p/as-validator.c.o src/libappstream.5.dylib.p/as-validator-issue.c.o src/libappstream.5.dylib.p/as-vercmp.c.o src/libappstream.5.dylib.p/as-version.c.o src/libappstream.5.dylib.p/as-video.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/libappstream.5.dylib -compatibility_version 5 -current_version 5 /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libglib-2.0.dylib /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libgobject-2.0.dylib /nix/store/12mp5fb651ivly10ka3xiz0098fzfp4c-curl-8.19.0/lib/libcurl.dylib /nix/store/ysakxr6kpryrdr77sriim9rdc8593jiy-libxmlb-0.3.25-lib/lib/libxmlb.dylib /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libgio-2.0.dylib /nix/store/1ij1f33zqwsbhrkpag7d0yz04p64m2fl-libxml2-2.15.1/lib/libxml2.dylib -lpthread none required /nix/store/6ni0zcjfzigrn0mzaz5ia830293s99xy-libfyaml-0.9.6/lib/libfyaml.dylib /nix/store/ff0aj2pp85sl42xvb2w59ynbk1330ygp-zstd-1.5.7/lib/libzstd.dylib -lstemmer
       > clang: error: no such file or directory: 'none'
       > clang: error: no such file or directory: 'required'
       > [86/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-compose.c.o
       > [87/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-result.c.o
       > [88/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-unit.c.o
       > [89/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-l10n.c.o
       > [90/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils.c.o
       > [91/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-image.c.o
       > [92/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-metainfo.c.o
       > [93/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-screenshots.c.o
       > [94/193] Compiling C object compose/libappstream-compose.0.dylib.p/asc-utils-fonts.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/7jsh70f7mbs80f30pi4q4siaiw7j7g64-appstream-1.1.2.drv
error: Cannot build '/nix/store/f7m6g5zw3ipzdi2jkwrm6rblylq1ljhj-zathura-cb-2026.02.03.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ygshx9vjim4jmqa50kl3f4i46l79rrf1-zathura-cb-2026.02.03
error: Cannot build '/nix/store/c4m8ic4fdzvv2qjpyayry8pn2qa9hpnv-zathura-djvu-2026.02.03.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g5l01nnn8mpbv4z1rh9pcayzrnby9ld5-zathura-djvu-2026.02.03
error: Cannot build '/nix/store/nlc822ys3kh5lkl7ygff71lj2mlsx3xx-zathura-pdf-mupdf-2026.02.03.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j89v08z5bbgxafz665bsya0q82cx8v4v-zathura-pdf-mupdf-2026.02.03
error: Cannot build '/nix/store/1rn76vifvd1h01fbn3mf0zsfi3n72xl6-zathura-ps-2026.02.03.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2ggmq2c9daakdca67gizy3x1cxa093j9-zathura-ps-2026.02.03
error: Build failed due to failed dependency
error: Cannot build '/nix/store/dyqpzaxcrr6nq78240yv15syp13dn5v7-zathura-with-plugins-2026.02.09.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cxxb4hy9cw3nn1jj9sn0liln1wjwswbj-zathura-with-plugins-2026.02.09
error: Build failed due to failed dependency
``` 

### Steps to reproduce

nix build "github:nixos/nixpkgs/04b0ec1e5baf4cd47dc9dc8c46e9ed8315da2451"#zathura on aarch64-darwin

### Expected behaviour

zathura should build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v5a3hshlzqsxx1slw7x4pbsx5xq8nmm4-source`

### Notify maintainers

      @sergei-mironov 
      @TethysSvensson 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/514738
