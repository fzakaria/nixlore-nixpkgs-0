From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openjdk8_headless
Date: Tue, 26 Aug 2025 12:20:07 +0000
Message-ID: <437102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437102
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/master#openjdk8_headless`

`nix build github:NixOS/nixpkgs/nixos-unstable#openjdk8_headless`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305622110

### Relevant log output

```console
error: builder for '/nix/store/b6nhndqajk6cg9w9is4vvqimfl1l68cr-openjdk-headless-8u462-b08.drv' failed with exit code 1;
       last 25 log lines:
       > searching for dependencies of /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/bin/java
       >     libz.so.1 -> found: /nix/store/5bc6m6cx56zfrz30b8wpdarh1qarqlzx-zlib-1.3.1/lib
       >     libjli.so -> found: /nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/jli
       > setting RPATH to: /nix/store/5bc6m6cx56zfrz30b8wpdarh1qarqlzx-zlib-1.3.1/lib:/nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/jli
       > setting interpreter of /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/bin/jcmd
       > searching for dependencies of /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/bin/jcmd
       >     libz.so.1 -> found: /nix/store/5bc6m6cx56zfrz30b8wpdarh1qarqlzx-zlib-1.3.1/lib
       >     libjli.so -> found: /nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/jli
       > setting RPATH to: /nix/store/5bc6m6cx56zfrz30b8wpdarh1qarqlzx-zlib-1.3.1/lib:/nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/jli
       > setting interpreter of /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/lib/jexec
       > searching for dependencies of /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/lib/jexec
       > searching for dependencies of /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/lib/amd64/libjawt.so
       >     libawt.so -> not found!
       >     libawt_xawt.so -> not found!
       >     libjava.so -> found: /nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64
       >     libjvm.so -> found: /nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/server
       > setting RPATH to: /nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64:/nix/store/mnld0jd4a20klr59pwfvjbsmhpdwn2i1-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/server
       > searching for dependencies of /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/lib/amd64/jli/libjli.so
       >     libz.so.1 -> found: /nix/store/5bc6m6cx56zfrz30b8wpdarh1qarqlzx-zlib-1.3.1/lib
       > setting RPATH to: /nix/store/5bc6m6cx56zfrz30b8wpdarh1qarqlzx-zlib-1.3.1/lib
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libawt.so wanted by /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/lib/amd64/libjawt.so
       > error: auto-patchelf could not satisfy dependency libawt_xawt.so wanted by /nix/store/2fm4vxrc4aqqzhyzzs35jxh7r0c8m4cr-openjdk-headless-8u462-b08/lib/openjdk/lib/amd64/libjawt.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/b6nhndqajk6cg9w9is4vvqimfl1l68cr-openjdk-headless-8u462-b08.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250825.3b9f00d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source`

### Notify maintainers

@edwtjo 
@Infinidoge 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437102
