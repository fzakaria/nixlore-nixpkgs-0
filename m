From: "Cakeday" <Cakeday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: beszel
Date: Wed, 04 Nov 2026 18:56:27 +0000
Message-ID: <583287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583287
X-GitHub-Login: Cakeday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **AI disclosure:** Drafted with an LLM coding agent (OpenCode, Claude Sonnet 5.5), which read the build log and searched upstream/nixpkgs. I reviewed the text and am responsible for it. The failing build was run by me with unmodified `pkgs.beszel`.

**TL;DR**
- beszel 0.21.1's check phase fails on aarch64-darwin: the tests bind a unix socket whose path (~123 bytes in the Nix build dir) exceeds macOS's 103-byte limit.
- Fixed upstream in henrygd/beszel#2729, but only on `main`; no release has it yet.
- Verified: applying that patch's `agent/*` changes makes the full suite pass. Workaround: apply the patch, or set `doCheck = false`.

### Nixpkgs version
Unstable (26.11), rev `1d060086d60cb76a40cf37109f979d88a5bd6396`

### Steps to reproduce
1. aarch64-darwin (macOS 27.2), nixpkgs with beszel 0.21.1 (#582729).
2. `nix build nixpkgs#beszel`
3. The check phase fails.

### Can Hydra reproduce this build failure?
Not yet: the last finished job on aarch64-darwin is beszel-0.21.0 (success), so 0.21.1 hasn't been built there. https://hydra.nixos.org/job/nixpkgs/unstable/beszel.aarch64-darwin/latest

### Relevant log output
```console
--- FAIL: TestLegacyHubGetsSinglePayload
    --- FAIL: TestLegacyHubGetsSinglePayload/legacy_cbor_hub_0.12.0
    --- FAIL: TestLegacyHubGetsSinglePayload/legacy_json_hub_0.11.1
    --- FAIL: TestLegacyHubGetsSinglePayload/unparsable_client_version
        server_test.go:1098: Condition never satisfied
FAIL    github.com/henrygd/beszel/agent 24.379s
```
### Cause
Upstream: henrygd/beszel#2730. The agent tests bind a unix socket at `t.TempDir()/beszel-test.sock`, which embeds the test name. In the Nix build, `TMPDIR` is `/nix/var/nix/builds/nix-<pid>-<n>` (39 chars here), so the path for `TestLegacyHubGetsSinglePayload/legacy_cbor_hub_0.12.0` is ~123 bytes. macOS limits unix socket paths to 103 bytes plus NUL, and a `bind` over that limit fails (`python3 -c 'import socket; socket.socket(socket.AF_UNIX).bind("/tmp/" + "a"*115)'` gives `AF_UNIX path too long`). `net.Listen("unix", ...)` fails the same way, so the tests time out with `Condition never satisfied`.

### Fix
Fixed upstream by henrygd/beszel#2729 (merged 2026-10-30), which makes the tests use a short `os.MkdirTemp("", "bz")` path. v0.21.1 was tagged 2026-10-22, before the fix, so the next release should resolve it.

Verified on aarch64-darwin: with `doCheck` left on and only the `agent/*` part of the PR applied, the full test suite passes, including `github.com/henrygd/beszel/agent`:
```nix
pkgs.beszel.overrideAttrs (o: {
  patches = (o.patches or [ ]) ++ [
    (pkgs.fetchpatch {
      url = "https://github.com/henrygd/beszel/pull/2729.patch";
      hash = "sha256-TSVwTXMo8V1tUEh9MpJn2F/c4GkCLeTiClR0K1dvXmw=";
      includes = [ "agent/*" ];
    })
  ];
})
```
### Workaround for affected users
Either apply the patch above, or skip the check phase until the next release:
```nix
pkgs.beszel.overrideAttrs { doCheck = false; }
```
This is safe here: the failure is in the test suite, not the built binaries. Alternatively, `fetchpatch` #2729, or add `TestLegacyHubGetsSinglePayload` (and `TestModernHubRequestResponse`, which upstream also lists as affected) to the darwin `skippedTests` in the package.

### System metadata
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`

### Notify maintainers
@bot-wxt1221 @arunoruto @BonusPlay

---
**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

- [x] This is a bug and not a support request.
- [x] This is not a duplicate of an existing issue (open and closed searched; #510220 is an older, different failure).
- [x] I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583287
