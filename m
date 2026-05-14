From: "protogenposting" <protogenposting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: valkey
Date: Thu, 14 May 2026 23:31:59 +0000
Message-ID: <520262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520262
X-GitHub-Login: protogenposting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. build anything that requires valkey

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/328058370

### Relevant log output

```console
error: Cannot build '/nix/store/d6ky94vjracanjjx69y5mwbahxzl8hz1-valkey-8.1.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c13ya9r9q66dj9n624x4m1cljnwjfbgd-valkey-8.1.7
       Last 25 log lines:
       >     (procedure "start_server" line 2)
       >     invoked from within
       > "start_server {tags {"psync2 external:skip"}} {
       > start_server {} {
       > start_server {} {
       >     # Config
       >     set debug_msg 0                 ; # Enable additio..."
       >     (file "tests/integration/psync2-reg.tcl" line 7)
       >     invoked from within
       > "source $path"
       >     (procedure "execute_test_file" line 4)
       >     invoked from within
       > "execute_test_file $data"
       >     (procedure "test_client_main" line 10)
       >     invoked from within
       > "test_client_main $::test_server_port "
       > Killing still running Valkey server 41508
       > Killing still running Valkey server 41523
       > Killing still running Valkey server 41835
       > Killing still running Valkey server 41850
       > Killing still running Valkey server 41865
       > Killing still running Valkey server 41880
       > Killing still running Valkey server 41895
       > Killing still running Valkey server 42977
       > Killing still running Valkey server 42992
       For full logs, run:
         nix log /nix/store/d6ky94vjracanjjx69y5mwbahxzl8hz1-valkey-8.1.7.drv
```

### Additional context

The issue is this is a bit inconsistent. The build failure happens with valkey on my main device but my laptop running nix is able to build it just fine. Both are using basically the same flake in 25.11.

I noticed there was a fix for it 2 days ago that was merged. I don't think this is the same issue since the log seems to be different.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.85, NixOS, 25.11 (Xantusia), 25.11.20260505.0c88e1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/7w2x8yric1i39jc4prsj2s1xrabm71yx-source`

### Notify maintainers

No maintainers apparently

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520262
