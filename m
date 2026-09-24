From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: git-annex
Date: Thu, 24 Sep 2026 12:53:38 +0000
Message-ID: <566500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566500
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build git-annex on current nixos-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/346780026

### Relevant log output

```console
Tests
  Repo Tests v10 locked
    Init Tests
      init:                                OK (0.24s)
      add:                                 OK (1.56s)
    bup remote:                            FAIL (1.04s)
      ./Test/Framework.hs:100:
      initremote failed with unexpected exit code (transcript follows)
      initremote foo (bup init...) 
      usage: [BUP_DIR=directory] bup init [-r host:path] [directory]
      
          -r, --remote ...      remote repository path
      
      error: remote /build/git-annex-10.20260421-src/.t/41/tmprepo0/dir has no colon
      
      git-annex: bup init failed
      failed
      initremote: 1 failed
      
      Use -p '/bup remote/' to rerun this test only.
    conflict resolution movein regression: OK (8.68s)
    migrate:                               OK (2.85s)
    move (numcopies):                      OK (1.65s)
    export and import of subdir:           OK (1.76s)

1 out of 7 tests failed (17.81s)
Tests
```

### Additional context

I think upstream (bup) has changed its command line interface and the git-annex tests haven't been updated yet. I think that's also true for more current git-annex releases. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260922.6774f7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/npdyscl47cix4zx28jbkv8hfrn38adiy-source`

### Notify maintainers

@peti 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/566500
