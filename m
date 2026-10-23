From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: miniserve (on btrfs)
Date: Fri, 23 Oct 2026 14:48:54 +0000
Message-ID: <577906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577906
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Be on btrfs
- nix build github:NixOS/nixpkgs/3a32588c117116d2bf0edc33915981398fab2b00#miniserve

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
failures:

---- archive_behave_differently_with_broken_symlinks::case_2_tar stdout ----
[miniserve stdout] miniserve v0.35.0
[miniserve stdout] Fri, 23 Oct 2026 14:03:43 +0000 [INFO] starting 4 workers
[miniserve stdout] Bound to [::]:39339, 0.0.0.0:39339
[miniserve stdout] Serving path /build/.tmpaOrNun
[miniserve stdout] Available at (non-exhaustive list):
[miniserve stdout]     http://127.0.0.1:39339
[miniserve stdout]     http://[::1]:39339
[miniserve stdout] 
[miniserve stdout] Fri, 23 Oct 2026 14:03:43 +0000 [INFO] Actix runtime found; starting in Actix runtime
[miniserve stdout] Fri, 23 Oct 2026 14:03:43 +0000 [INFO] starting service: "actix-web-service-[::]:39339", workers: 4, listening on: [::]:39339
[miniserve stdout] Fri, 23 Oct 2026 14:03:43 +0000 [INFO] starting service: "actix-web-service-0.0.0.0:39339", workers: 4, listening on: 0.0.0.0:39339
[miniserve stderr] Fri, 23 Oct 2026 14:03:43 +0000 [ERROR] Error during archive creation: ArchiveCreationError("tarball", IoError("Failed to append the content of '/build/.tmpaOrNun/' to>
[miniserve stdout] Fri, 23 Oct 2026 14:03:43 +0000 [INFO] Creating an archive (tar) of /build/.tmpaOrNun/...
[miniserve stdout] Fri, 23 Oct 2026 14:03:43 +0000 [INFO] 127.0.0.1 "GET /?download=tar HTTP/1.1" 200 1536 "-" "-" 0.001505

thread 'archive_behave_differently_with_broken_symlinks::case_2_tar' (8605) panicked at tests/archive.rs:234:34:
assertion failed: byte_len >= len
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    archive_behave_differently_with_broken_symlinks::case_2_tar

test result: FAILED. 14 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.33s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), j_7e3d473_20261018000424`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/fz97yw93s024npdjqbvlb9c6m4jb1lkm-source`

### Notify maintainers

@Defelo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [ ] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577906
