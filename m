From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Mon, 31 Aug 2026 18:24:11 +0000
Message-ID: <549345.c5482647268@nixpkgs.nixlore.dev>
In-Reply-To: <549345@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#issuecomment-5482647268
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto Nixpkgs master at `62e806e0851b25472bffb463839c4d3d2141c9f7`
and rewritten as a single commit. `sebfried` is already in
`maintainer-list.nix`, so the duplicate maintainer commit is gone and there is
no longer an open dependency on another pull request.

**The important change since the last push is a launch fix.** The previous
revision built and passed every static check but died at startup on macOS:

```
Termination Reason: Namespace DYLD, Code 1, Library missing
Library not loaded: .../libiconv.2.dylib
Reason: ... code signature ... not valid for use in process:
        mapping process and mapped file (non-platform) have different Team IDs
```

The ad-hoc hardened-runtime signature enforces library validation, which admits
a dylib only if it is a platform binary or shares the process' team identifier.
An ad-hoc signature has no team identifier, and the binary links Nixpkgs'
`libiconv`, so dyld refused the mapping and aborted before `main`. Restoring
`com.apple.security.cs.disable-library-validation` on the main binary only —
the sidecars keep empty entitlements — fixes it. I verified the fixed bundle
stays alive for 30 s with `libiconv.2.dylib` actually mapped into the process,
and that the pre-fix binary still reproduces the abort as a control.

Other changes since the last push:

- Deleted `disable-updater.patch`. It was dead. Updater registration is
  entirely inside `#[cfg(buzz_updater_enabled)]`, `build.rs` only sets that cfg
  when both `BUZZ_UPDATER_*` variables are non-empty, and the frontend's
  updater hook already reports `unavailable` when the plugin is missing. The
  capability entries it removed also resolve fine, because
  `tauri-plugin-updater` is an unconditional dependency.
- Replaced the updater install check. The old one grepped for an endpoint
  literal that upstream's release pipeline injects and that never exists in the
  source tree, so it could not fail. It now greps for the plugin's HTTP user
  agent, which upstream's official binary does contain.
- Added `__darwinAllowLocalNetworking = true`. Thirteen upstream test sources
  bind `127.0.0.1:0` and connect to it, which a sandboxed Darwin builder denies
  by default. This is probably why the aarch64-darwin ofborg build never
  finished.
- Dropped `--code-signature-flags main:runtime`. Measured against a bundle with
  the main signature removed, that selector leaves `flags=0x2(adhoc)`; only the
  path-scoped selector produces `adhoc,runtime`.
- Dropped `strictDeps = true`, which `buildRustPackage` already sets, and
  `__structuredAttrs`, which nothing here needed.
- Added an install check that no imported sidecar kept upstream's entitlements.
  `rcodesign` carries a binary's previous entitlements over, so without the
  explicit empty plists all six sidecars would keep camera, microphone, and
  `disable-library-validation`.
- Fixed the injected GStreamer plugin path to `/usr/lib/gstreamer-1.0`. In the
  `buildFHSEnv` rootfs `/usr/lib` is a symlink to `/usr/lib64`, and I confirmed
  inside the namespace that the path resolves to 266 plugins.

Two limitations I want to state plainly rather than have someone discover:
I did not exercise camera, microphone, or managed-agent workflows end to end,
and I did not re-verify a rendered window on Linux in this round. The
entitlement and plist checks are static.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with the package
changes, the validation, and this comment. I reviewed them and accept
responsibility for their contents.
