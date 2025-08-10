From: "jeremypenner" <jeremypenner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: liblinphone
Date: Sun, 10 Aug 2025 00:48:44 +0000
Message-ID: <432401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432401
X-GitHub-Login: jeremypenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. From a shell, run `nix run github:NixOS/nixpkgs/nixos-unstable#linphone`
2. Observe build failure building `liblinphone-5.2.98`.

It appears to be choking on a missing / deprecated libxml2 function. Hopefully a version bump is all that's needed?

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/304214931

### Relevant log output
```console
[ 10%] Building CXX object coreapi/CMakeFiles/linphone-coreapi.dir/lpc2xml.c.o
/build/source/coreapi/lpc2xml.c: In function 'xmlChar* convert_iso_to_utf8(const char*)':
/build/source/coreapi/lpc2xml.c:46:32: warning: '_xmlCharEncodingHandler::input' is deprecated [-Wdeprecated-declarations]
   46 |                 ret = handler->input(out, &out_size, (const xmlChar *)in, &temp);
      |                                ^~~~~
In file included from /nix/store/nlqy7cl7gcpiiarxbiwvhrqkz8cy97fy-libxml2-2.14.4-unstable-2025-06-20-dev/include/libxml2/libxml/parser.h:25,
                 from /nix/store/nlqy7cl7gcpiiarxbiwvhrqkz8cy97fy-libxml2-2.14.4-unstable-2025-06-20-dev/include/libxml2/libxml/tree.h:17,
                 from /nix/store/nlqy7cl7gcpiiarxbiwvhrqkz8cy97fy-libxml2-2.14.4-unstable-2025-06-20-dev/include/libxml2/libxml/xmlsave.h:14,
                 from /build/source/coreapi/lpc2xml.c:23:
/nix/store/nlqy7cl7gcpiiarxbiwvhrqkz8cy97fy-libxml2-2.14.4-unstable-2025-06-20-dev/include/libxml2/libxml/encoding.h:173:7: note: declared here
  173 |     } input XML_DEPRECATED_MEMBER;
      |       ^~~~~
/build/source/coreapi/lpc2xml.c:46:32: warning: '_xmlCharEncodingHandler::input' is deprecated [-Wdeprecated-declarations]
   46 |                 ret = handler->input(out, &out_size, (const xmlChar *)in, &temp);
      |                                ^~~~~
/nix/store/nlqy7cl7gcpiiarxbiwvhrqkz8cy97fy-libxml2-2.14.4-unstable-2025-06-20-dev/include/libxml2/libxml/encoding.h:173:7: note: declared here
  173 |     } input XML_DEPRECATED_MEMBER;
      |       ^~~~~
/build/source/coreapi/lpc2xml.c:46:32: warning: '_xmlCharEncodingHandler::input' is deprecated [-Wdeprecated-declarations]
   46 |                 ret = handler->input(out, &out_size, (const xmlChar *)in, &temp);
      |                                ^~~~~
/nix/store/nlqy7cl7gcpiiarxbiwvhrqkz8cy97fy-libxml2-2.14.4-unstable-2025-06-20-dev/include/libxml2/libxml/encoding.h:173:7: note: declared here
  173 |     } input XML_DEPRECATED_MEMBER;
      |       ^~~~~
/build/source/coreapi/lpc2xml.c:46:37: error: no match for call to '(_xmlCharEncodingHandler::<unnamed union>) (xmlChar*&, int*, const xmlChar*, int*)'
   46 |                 ret = handler->input(out, &out_size, (const xmlChar *)in, &temp);
      |                       ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [coreapi/CMakeFiles/linphone-coreapi.dir/build.make:471: coreapi/CMakeFiles/linphone-coreapi.dir/lpc2xml.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:426: coreapi/CMakeFiles/linphone-coreapi.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250806.c2ae88e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3-pre20250723-1a4393d
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jeremy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jeremy/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jeremy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jeremy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jeremy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/wzvcw93ncl4cnw7062mn77q4ym2hmxb1-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/y8cm1z9v1aaak2lqziilz6b2vjprxsp6-lix-2.93.3-pre20250723-1a4393d/share`
 - nixpkgs: `/nix/store/l98x43ylm65fckcml3fmcsxlyf748qkc-source`

### Notify maintainers

@jluttine
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432401
