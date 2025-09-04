From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mdsf
Date: Thu, 04 Sep 2025 12:09:24 +0000
Message-ID: <440134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440134
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

run `nix run nixpkgs#mdsf` in `x86_64-darwin` machine.   

See this: https://hydra.nixos.org/search?query=mdsf . There is no build for `x86_64-darwin`.

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build

https://hydra.nixos.org/build/306430269/nixlog/4

### Relevant log output

```console
$ nix run nixpkgs#mdsf
error: builder for '/nix/store/z441rwj90i6zpcbxkdn0q17swdx74gg9-mdsf-0.10.5.drv' failed with exit code 101;
       last 25 log lines:
       >     },
       > }
       >
       > thread 'test_clang_format::test_clang_format_json_574b008e140f1be6' panicked at /private/tmp/nix-build-rustc-1.89.0.drv-0/rustc-1.89.0-src/library/core/src/ops/function.rs:250:5:
       > Unexpected success
       > command=`cd "/private/tmp/nix-build-mdsf-0.10.5.drv-0/mdsf-tool-testlohRSB" && "/private/tmp/nix-build-mdsf-0.10.5.drv-0/source/target/x86_64-apple-darwin/release/mdsf" "verify" "--debug" "--log-level" "trace" "/private/tmp/nix-build-mdsf-0.10.5.drv-0/mdsf-tool-testlohRSB/mdsf-testHolSCV09mWUCCNDDNG.md"`
       > code=0
       > stdout=""
       > stderr="/private/tmp/nix-build-mdsf-0.10.5.drv-0/mdsf-tool-testlohRSB/mdsf-testHolSCV09mWUCCNDDNG.md finished in 0ms (unchanged)\n"
       >
       >
       >
       > failures:
       >     test_clang_format::test_clang_format_c_bb10810bd7d8a71
       >     test_clang_format::test_clang_format_cpp_8a39c61364dbbe50
       >     test_clang_format::test_clang_format_csharp_8ebf20c1ddcd1aeb
       >     test_clang_format::test_clang_format_java_c4fcc280a3a8aac0
       >     test_clang_format::test_clang_format_javascript_d6184d76490772e9
       >     test_clang_format::test_clang_format_json_574b008e140f1be6
       >     test_clang_format::test_clang_format_objective_c_3d56455568c6e83f
       >     test_clang_format::test_clang_format_protobuf_7be6def196942f83
       >
       > test result: FAILED(B. 0 passed; 8 failed; 190 ignored; 0 measured; 0 filtered out; finished in 0.03s
       >
       > error: test failed, to rerun pass `-p mdsf --test tooling`
       For full logs, run:
         nix log /nix/store/z441rwj90i6zpcbxkdn0q17swdx74gg9-mdsf-0.10.5.drv
```

### Additional context

I think it should build in hydra for `x86_64-darwin`.

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.7.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8i24cck7njcpkxkrj550fjgdpk9q14kc-mfvg1blms6k3rfkgxr3q17cyswv9p3z3-source`

### Notify maintainers

@luftmensch-luftmensch 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440134
