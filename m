From: "stepelu" <stepelu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nono 0.74.0 on aarch64-darwin
Date: Tue, 01 Sep 2026 02:14:05 +0000
Message-ID: <558647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558647
X-GitHub-Login: stepelu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce


Hi,

nono 0.74.0 fails to build on aarch64-darwin at Nixpkgs commit e8be7818e19ada32105a8af937a6a473b38167ca.

Reproduction:

nix build -L 'github:NixOS/nixpkgs/e8be7818e19ada32105a8af937a6a473b38167ca#nono'

The failing test is:

why_self_reports_active_profile_deny_before_covering_allow

nono: Sandbox initialization failed: Refusing to grant '/nix' (source: group:system_read_macos) because it overlaps protected nono state root '/nix/var/nix/builds/.../.home/.local/state/nono'.

The Nixpkgs package expression (https://github.com/NixOS/nixpkgs/blob/e8be7818e19ada32105a8af937a6a473b38167ca/pkgs/by-name/no/nono/package.nix) already skips several Darwin tests for this same /nix protected-state conflict.

Would adding "why_self_reports_active_profile_deny_before_covering_allow" to the Darwin skip list be the appropriate fix?
The update came through Nixpkgs PR #556028, which was tested on x86_64-linux but not aarch64-darwin.

I can see this is a recurring pain point (I observed similar failures a few months back).

Thanks.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343831843

### Relevant log output

```console
Running tests/why_deny.rs
running 2 tests
test why_self_reports_active_profile_deny_before_covering_allow ... FAILED
test why_reports_profile_deny_before_covering_allow ... ok
failures:
---- why_self_reports_active_profile_deny_before_covering_allow stdout ----
thread 'why_self_reports_active_profile_deny_before_covering_allow' panicked at crates/nono-cli/tests/why_deny.rs:92:5:
sandboxed nono why --self failed: nono: Sandbox initialization failed: Refusing to grant '/nix' (source: group:system_read_macos) because it overlaps protected nono state root '/
nix/var/nix/builds/nix-22585-2564252492/.home/.local/state/nono'.
failures:
    why_self_reports_active_profile_deny_before_covering_allow
test result: FAILED. 1 passed; 1 failed
error: test failed, to rerun pass `-p nono-cli --test why_deny`
```

### Additional context

AI disclosure: I used OpenAI Codex (sol 5.6 ultra) to help analyze the build logs, locate the matching Hydra build, and draft this report. I manually reviewed the report and verified it against my local failure and the linked Hydra build.

### System metadata

```
~/config ▶ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (6.1 KiB download, 73.9 KiB unpacked):
  /nix/store/x8y0gf0ahwbb80y3i1dixxwybda07fa7-DarwinTools-1
  /nix/store/f04hvy1qylrvhpdwqwmpnshcvljf8s1j-nix-info
copying path '/nix/store/x8y0gf0ahwbb80y3i1dixxwybda07fa7-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/f04hvy1qylrvhpdwqwmpnshcvljf8s1j-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/62kq5xw2xr0n2ynav6ayx96nbjqbclsm-nixpkgs/nixpkgs`
 ```

### Notify maintainers

Tagging  @06kellyjac .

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558647
