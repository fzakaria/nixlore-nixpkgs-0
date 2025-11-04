From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron_38 on staging-next
Date: Tue, 04 Nov 2025 13:45:45 +0000
Message-ID: <458474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458474
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- staging-next (25.11)

### Steps to reproduce

nix build nixpkgs/staging-next#electron_38.unwrapped

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/312423452

### Relevant log output

```console
[16278/44240] LINK ./transport_security_state_generator
FAILED: [code=1] transport_security_state_generator 
"python3" "../../build/toolchain/gcc_link_wrapper.py" --output="./transport_security_state_generator" -- clang++ -fuse-ld=lld -Wl,--fatal-warnings -Wl,--build-id=sha1 >
Warning: supplying the --target aarch64-linux-gnu != aarch64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not >
ld.lld: error: undefined symbol: __rustc::__rust_alloc_error_handler_should_panic_v2
>>> referenced by alloc.c2ea7e253acab541-cgu.05
>>>               alloc-a80082e8e8aebf1e.alloc.c2ea7e253acab541-cgu.05.rcgu.o:(__rustc::__rdl_oom) in archive prebuilt_rustc_sysroot/lib/rustlib/aarch64-unknown-linux->
>>> referenced by std.173efb0c415302a9-cgu.08
>>>               std-430c110f212578db.std.173efb0c415302a9-cgu.08.rcgu.o:(std::alloc::default_alloc_error_hook::ha41b325623935874) in archive prebuilt_rustc_sysroot/l>
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```

### Additional context

Very likely caused by the Rust 1.90 update queued in staging-next. electron_39 builds fine, so some backporting of parts of a rust roll is probably needed.

### System metadata

N/A

### Notify maintainers

@yayayayaka  @teutat3s  @TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458474
