From: "sircam-html" <sircam-html@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium 148.0.7778.178 build fails on nixos/release-25.11 (Dependency failed)
Date: Sun, 24 May 2026 21:16:38 +0000
Message-ID: <523780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523780
X-GitHub-Login: sircam-html
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

<h2>Description</h2>
Chromium `148.0.7778.178` is currently failing to build on the `nixos/release-25.11` jobset since **May 22, 2026**, while the same version builds successfully on `nixos/trunk-combined` (unstable).
This forces users on 25.11 stable with `chromium` in their configuration to compile from scratch locally instead of downloading a pre-built binary from cache.
<h2>Hydra Evidence</h2>
**25.11 stable (broken):**

Status | Version | Date
-- | -- | --
✖ Dependency failed | chromium-148.0.7778.178 | 2026-05-22
✔ Success | chromium-148.0.7778.167 | 2026-05-14

<h2>Steps to Reproduce</h2>

- Be on NixOS 25.11 stable
- Add `chromium` to `configuration.nix` or `home.nix`
- Run `nixos-rebuild switch` or `home-manager switch`
- Nix fails to find a cached binary and compiles from scratch

## Expected Behavior

Chromium `148.0.7778.178` should build successfully on `nixos/release-25.11` and have a pre-built binary available in the Nix binary cache (`cache.nixos.org`), just as it does on `nixos/trunk-combined` (unstable). Users should be able to download the pre-built binary instead of compiling from scratch locally.

### Screenshots

This is 2 hours later still compiling
https://github.com/user-attachments/assets/2edf7ef0-9f35-417f-90e5-d8a3b9f053e8

https://github.com/user-attachments/assets/f0e3a0e2-45ab-4172-86a6-f8d0004c0f3f

### Relevant log output
```console
https://hydra.nixos.org/build/329719706/log
```
<h2>Additional context</h2>

- Users on 25.11 stable are forced to compile Chromium locally
- Compilation involves around **44k 45k files**
- Takes **6 hours** on a powerful machine (16 cores)
- I started at 2:36PM, and 2.5 hours later i was at 60%

Progress:
✅ Skia
✅ Perfetto
✅ SwiftShader
✅ SPIRV-Tools
✅ V8
🔄 Blink ← i was here 2.5  hours later (~60%)
⏳ Chrome UI
⏳ Final linking

<h2>System Information</h2>

- NixOS version: `25.11.11278.b77b3de87756 (Xantusia)`
- Affected package: `chromium-148.0.7778.178`
- Channel: `nixos-25.11`
</body></html>

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523780
