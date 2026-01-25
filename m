From: "isning" <isning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guile-git: failing test
Date: Sun, 25 Jan 2026 07:36:14 +0000
Message-ID: <483574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483574
X-GitHub-Login: isning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`guile-git` is failing the test and can not build with `doCheck = true`

### Steps to reproduce

1. `services.guix.enable=true;`
2. Build the system

### Expected behaviour

The package should build successfully

### Screenshots

### Relevant log output
```console
nix log /nix/store/w3ahwhdlwm8b5pcbr6mm7s06yr4fkvfd-guile-git-0.10.0.drv

......
test-name: #f
location: /build/source/tests/describe.scm:77
source:
+ (test-equal
+  "describe workdir, invalid strategy"
+  #f
+  (let* ((repository (repository-open directory))
+         (oid (reference-target (repository-head repository)))
+         (commit (commit-lookup repository oid))
+         (options (make-describe-options #:strategy 'foo)))
+    (describe-format (describe-commit commit options))))
actual-error:
+ #<&compound-exception components: (#<&error> #<&irritants irritants: (#<<git-error> code: -21 message: "no error" class: 0>)> #<&exception-with-k>
result: FAIL
......(PASSes skipped)
============================================================================
Testsuite summary for Guile-Git 0.10.0
============================================================================
# TOTAL: 145
# PASS:  138
# SKIP:  6
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log for debugging.
============================================================================
make[2]: *** [Makefile:1025: test-suite.log] Error 1
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:1160: check-TESTS] Error 2
make[1]: *** Waiting for unfinished jobs....
PASS: git_signature
PASS: git_error
PASS: git_strarray
PASS: git_status_options
PASS: git_diff_file
PASS: git_diff_binary_file
PASS: git_diff_delta
PASS: git_diff_binary
PASS: git_status_entry
PASS: git_diff_line
PASS: git_diff_hunk
PASS: git_config_entry
PASS: git_proxy_options
PASS: git_indexer_progress
PASS: git_remote_callbacks
PASS: git_fetch_options
PASS: git_checkout_options
PASS: git_clone_options
PASS: git_submodule_update_options
PASS: git_remote_head
PASS: git_describe_options
PASS: git_describe_format_options
PASS: git_diff_options
make[1]: Leaving directory '/build/source'
make: *** [Makefile:1373: check-am] Error 2
```
### Additional context

I'm using nixos.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260123.c5296fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/8hx8jwa24q6rkzhca9iqy5ckk9rbphi1-source`

### Notify maintainers

@ethancedwards8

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
GitHub: https://github.com/NixOS/nixpkgs/issues/483574
