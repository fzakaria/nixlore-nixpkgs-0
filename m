From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: intiface-central
Date: Fri, 13 Nov 2026 05:52:31 +0000
Message-ID: <587523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587523
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1) `nix build github:NixOS/nixpkgs/d4f25a3#intiface-central`
2) Observe build failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352607501 

### Relevant log output

```console
intiface-central> warning: aws-lc-sys@0.45.0: Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
intiface-central> warning: aws-lc-sys@0.45.0: Value: 1 is true.
intiface-central> warning: aws-lc-sys@0.45.0: Environment Variable found 'CARGO_ENCODED_RUSTFLAGS': '-Cforce-frame-pointers=yes'
intiface-central> warning: aws-lc-sys@0.45.0: Emitting configuration: cargo:rustc-cfg=universal
intiface-central> error: failed to run custom build command for `aws-lc-sys v0.45.0`
intiface-central> 
intiface-central> Caused by:
intiface-central>   process didn't exit successfully: `/build/source/rust/target/release/build/aws-lc-sys-924d9c5005e87d5d/build-script-main` (exit status: 101)
intiface-central>   --- stdout
[redacted as irrelevant, just cargo:run_if_env_changed stuff]
intiface-central> 
intiface-central>   --- stderr
intiface-central> 
intiface-central>   thread 'main' (2299) panicked at /build/intiface-central-3.2.2+46-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
intiface-central>   AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
intiface-central>   Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
intiface-central>   Re-run with `-vv` to see why each discovered candidate was rejected.
intiface-central>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
intiface-central> warning: build failed, waiting for other jobs to finish...
```

### Additional context

Build failed in rust lib

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11.20260919.20b1ddd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/hqplg5bh73ijq5g6xpwsxsgvz4fj6v2r-source`

### Notify maintainers

@999eagle 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587523
