From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: forgejo
Date: Wed, 22 Apr 2026 02:52:37 +0000
Message-ID: <512239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512239
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

I do not have a step-by-step guide to reproduce this build failure as I rely on the Hydra cache for aarch64 artifacts. The following commands in a REPL may evaluate to the same error that Hydra sees.

nix-repl

:lf github:/nixos/nixpkgs/e07580dae397

:b legacyPackages.aarch64-linux.forgejo

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326696257

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/51ikalvzr05lamzcnb5awn783l9z2jw0-source
source root is source
Running phase: patchPhase
applying patch /nix/store/z37y57cp2n3fai1sjvr7221k41hprrf5-static-root-path.patch
patching file modules/setting/server.go
Hunk #1 succeeded at 292 (offset -25 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./.
Building subPackage ./contrib/environment-to-ini
buildPhase completed in 1 minutes 36 seconds
Running phase: checkPhase
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
hint:
hint: Disable this message with "git config set advice.defaultBranchName false"
Initialized empty Git repository in /build/source/.git/
# cd /build/source; git -c log.showsignature=false log -1 --format=%H:%ct
fatal: your current branch 'master' does not have any commits yet
?       forgejo.org     [no test files]
ok      forgejo.org/build/codeformat    0.008s
ok      forgejo.org/build/lint-locale   0.025s
?       forgejo.org/build/lint-locale-usage     [no test files]
ok      forgejo.org/build/lint-locale-usage/bin 0.132s
ok      forgejo.org/cmd 1.462s
ok      forgejo.org/cmd/forgejo 0.140s
?       forgejo.org/contrib/environment-to-ini  [no test files]
ok      forgejo.org/models      2.250s
ok      forgejo.org/models/actions      7.729s
ok      forgejo.org/models/activities   1.108s
?       forgejo.org/models/admin        [no test files]
ok      forgejo.org/models/asymkey      0.774s
?       forgejo.org/models/asymkey/lint-locale-usage    [no test files]
ok      forgejo.org/models/auth 1.652s
ok      forgejo.org/models/avatars      0.429s
ok      forgejo.org/models/db   2.194s
?       forgejo.org/models/db/install   [no test files]
ok      forgejo.org/models/db/paginator 0.440s
ok      forgejo.org/models/dbfs 0.460s
ok      forgejo.org/models/forgefed     0.083s
ok      forgejo.org/models/forgejo/semver       0.474s
ok      forgejo.org/models/git  1.071s
ok      forgejo.org/models/issues       12.816s
?       forgejo.org/models/moderation   [no test files]
ok      forgejo.org/models/organization 2.435s
ok      forgejo.org/models/packages     0.583s
?       forgejo.org/models/packages/alpine      [no test files]
?       forgejo.org/models/packages/alt [no test files]
?       forgejo.org/models/packages/conan       [no test files]
?       forgejo.org/models/packages/conda       [no test files]
?       forgejo.org/models/packages/container   [no test files]
?       forgejo.org/models/packages/cran        [no test files]
ok      forgejo.org/models/packages/debian      0.597s
?       forgejo.org/models/packages/nuget       [no test files]
?       forgejo.org/models/packages/rpm [no test files]
?       forgejo.org/models/perm [no test files]
ok      forgejo.org/models/perm/access  0.629s
ok      forgejo.org/models/project      0.556s
?       forgejo.org/models/pull [no test files]
ok      forgejo.org/models/quota        0.550s
ok      forgejo.org/models/repo 2.408s
ok      forgejo.org/models/secret       0.521s
?       forgejo.org/models/shared/types [no test files]
ok      forgejo.org/models/system       0.399s
ok      forgejo.org/models/unit 0.015s
?       forgejo.org/models/unit/lint-locale-usage       [no test files]
ok      forgejo.org/models/unit/tests   0.015s
ok      forgejo.org/models/unittest     0.202s
ok      forgejo.org/models/user 1.908s
ok      forgejo.org/models/webhook      0.513s
ok      forgejo.org/modules/actions     0.284s
ok      forgejo.org/modules/activitypub 3.125s
ok      forgejo.org/modules/analyze     0.049s
ok      forgejo.org/modules/assetfs     0.012s
?       forgejo.org/modules/auth        [no test files]
ok      forgejo.org/modules/auth/openid 0.109s
?       forgejo.org/modules/auth/pam    [no test files]
ok      forgejo.org/modules/auth/password       0.021s
ok      forgejo.org/modules/auth/password/hash  12.188s
ok      forgejo.org/modules/auth/password/pwn   0.016s [no tests to run]
ok      forgejo.org/modules/auth/webauthn       0.080s
ok      forgejo.org/modules/avatar      0.374s
?       forgejo.org/modules/avatar/identicon    [no test files]
ok      forgejo.org/modules/base        0.075s
ok      forgejo.org/modules/cache       0.209s
ok      forgejo.org/modules/card        8.034s
ok      forgejo.org/modules/charset     0.148s
?       forgejo.org/modules/charset/ambiguous   [no test files]
?       forgejo.org/modules/charset/invisible   [no test files]
ok      forgejo.org/modules/container   0.007s
ok      forgejo.org/modules/csv 0.106s
ok      forgejo.org/modules/emoji       0.018s
ok      forgejo.org/modules/eventsource 0.127s
ok      forgejo.org/modules/forgefed    0.089s
ok      forgejo.org/modules/generate    0.008s
ok      forgejo.org/modules/git 2.625s
ok      forgejo.org/modules/git/foreachref      0.009s
?       forgejo.org/modules/git/internal        [no test files]
?       forgejo.org/modules/git/pipeline        [no test files]
ok      forgejo.org/modules/git/pushoptions     0.009s
ok      forgejo.org/modules/git/url     0.010s
?       forgejo.org/modules/gitrepo     [no test files]
ok      forgejo.org/modules/graceful    0.016s
ok      forgejo.org/modules/graceful/releasereopen      0.008s
ok      forgejo.org/modules/hcaptcha    0.016s [no tests to run]
ok      forgejo.org/modules/highlight   0.130s
ok      forgejo.org/modules/hostmatcher 0.008s
?       forgejo.org/modules/html        [no test files]
ok      forgejo.org/modules/httpcache   0.021s
ok      forgejo.org/modules/httplib     0.030s
ok      forgejo.org/modules/indexer/code        0.887s
?       forgejo.org/modules/indexer/code/bleve  [no test files]
ok      forgejo.org/modules/indexer/code/bleve/tokenizer/hierarchy      0.008s
ok      forgejo.org/modules/indexer/code/elasticsearch  0.107s
?       forgejo.org/modules/indexer/code/internal       [no test files]
?       forgejo.org/modules/indexer/internal    [no test files]
ok      forgejo.org/modules/indexer/internal/bleve      0.031s
?       forgejo.org/modules/indexer/internal/db [no test files]
?       forgejo.org/modules/indexer/internal/elasticsearch      [no test files]
?       forgejo.org/modules/indexer/internal/meilisearch        [no test files]
2026/04/20 00:18:07 ...s/storage/storage.go:157:initAttachments() [I] Initialising Attachment storage with type: local
2026/04/20 00:18:07 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata1650485702/attachments
2026/04/20 00:18:07 ...s/storage/storage.go:147:initAvatars() [I] Initialising Avatar storage with type: local
2026/04/20 00:18:07 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata1650485702/avatars
2026/04/20 00:18:07 ...s/storage/storage.go:173:initRepoAvatars() [I] Initialising Repository Avatar storage with type: local
2026/04/20 00:18:07 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata1650485702/repo-avatars
2026/04/20 00:18:07 ...s/storage/storage.go:179:initRepoArchives() [I] Initialising Repository Archive storage with type: local
2026/04/20 00:18:07 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata1650485702/repo-archive
2026/04/20 00:18:07 ...s/storage/storage.go:189:initPackages() [I] Initialising Packages storage with type: local
2026/04/20 00:18:07 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata1650485702/packages
2026/04/20 00:18:07 ...s/storage/storage.go:200:initActions() [I] Initialising Actions storage with type: local
2026/04/20 00:18:07 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/appdata1650485702/actions_log
2026/04/20 00:18:07 ...s/storage/storage.go:204:initActions() [I] Initialising ActionsArtifacts storage with type: local
2026/04/20 00:18:07 ...les/storage/local.go:33:NewLocalStorage() [I] Creating new Local Storage at /build/go-build82825958/b001/data/actions_artifacts
2026/04/20 00:18:08 ...er/issues/indexer.go:80:func1() [I] PID 62369: Initializing Issue Indexer: db
2026/04/20 00:18:08 ...er/issues/indexer.go:80:func1() [I] PID 62369: Initializing Issue Indexer: bleve
--- FAIL: TestBleveDeleteIssue (0.34s)
    testing.go:1369: TempDir RemoveAll cleanup: unlinkat /build/TestBleveDeleteIssue301692762/001/indexers/issues.bleve/store: directory not empty
FAIL
FAIL    forgejo.org/modules/indexer/issues      0.933s
FAIL
```
### Additional context

The [patch](https://github.com/NixOS/nixpkgs/pull/509969) for the flaky test was [removed](https://github.com/NixOS/nixpkgs/commit/d5c2bee0d3bc6d06c19f924e5e7da5b7c3cfd8ff) when Forgejo was bumped to v15.0. But on Hydra, the test is failing and the build fails. Although the error looks to be slightly different to what was reported in the original issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12, NixOS, 25.11 (Xantusia), 25.11.20260419.e07580d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/31p6wzh61wn3vnf345ss7226azny4z7p-source`

Note: The error occurs with NixOS 25.11 e07580dae397.

### Notify maintainers

@adamcstephens @bendlas @christoph-heiss @emilylange @nycodeghg @pyrox0 @tebriel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512239
