From: "FrameAutomata" <FrameAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 2.31.2 -> 2.32.0
Date: Fri, 04 Sep 2026 20:05:16 +0000
Message-ID: <559922.r5117345029@nixpkgs.nixlore.dev>
In-Reply-To: <559922@nixpkgs.nixlore.dev>
References: <559922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559922#pullrequestreview-5117345029
X-GitHub-Login: FrameAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] any change of upstream are verified
- [ ] the motives for any special packaging choices are documented *(N/A — the diff is a version and a hash)*
- [x] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed *(N/A — no patches)*
- [ ] patches that are remotely available are fetched rather than vendored *(N/A — no patches)*

##### Tested

x86_64-linux, from a local build of the PR branch, run under
`systemd-run --user -p PrivateNetwork=yes -p ProtectHome=yes -p PrivateTmp=yes`
with `HOME` and the working directory inside the sandbox's private `/tmp`:
```
$ conan --version && conan new cmake_lib -d name=hello -d version=1.0 && conan inspect .
Conan version 2.32.0
File saved: CMakeLists.txt
File saved: conanfile.py
File saved: include/hello.h
File saved: src/hello.cpp
File saved: test_package/CMakeLists.txt
File saved: test_package/conanfile.py
File saved: test_package/src/example.cpp
author: <Put your name here> <And your email here>
default_options:
    shared: False
    fPIC: True
description: <Description of hello package here>
generators: []
label:
languages: []
license: <Put the package license here>
name: hello
options:
    fPIC: True
    shared: False
options_definitions:
    shared: ['True', 'False']
    fPIC: ['True', 'False']
package_type: library
requires: []
revision_mode: hash
settings: ['os', 'compiler', 'build_type', 'arch']
topics: ['<Put some tag here>', '<here>', '<and here>']
url: <Package recipe repository url here, for issues about the package>
vendor: False
version: 1.0
```
Not exercised: building an actual package, and any remote or registry operation
— both need a compiler and network access, and the sandbox had neither.

##### Possible improvements

None.

##### Comments

The build result here is worth a little more than a compile: the package runs
upstream's own pytest suite in `checkPhase`, so the green report is that suite
passing on both Linux systems. Two of the entries in `disabledTests`
(`test_conan_new`, `test_conan_new_compiles`) are skipped for want of a `cmake`
tool version, which is the path the `conan new` run above covers by hand.

The 2.32.0 release notes list the removal of the deprecated `--order-by`
behavior and of empty version ranges as the notable removal in this release.

Build check run on my [nixpkgs-review-gha](https://github.com/FrameAutomata/nixpkgs-review-gha)
fork: https://github.com/FrameAutomata/nixpkgs-review-gha/actions/runs/33889227032

Parts of this comment were drafted with an AI assistant (Claude) and checked by me.

Reviewed-by: FrameAutomata <FrameAutomata@users.noreply.github.com>
