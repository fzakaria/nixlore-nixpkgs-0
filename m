From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: t3code: Hyprland SnapShot capture helper is missing from the package
Date: Thu, 15 Oct 2026 23:22:21 +0000
Message-ID: <574645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574645
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `t3code` desktop app can't set up SnapShots on Hyprland, because the package doesn't include the Hyprland capture helper that the app copies into place during setup.

- Upstream builds the helper from `native/hyprland-snap-shot` (a small Rust crate, `t3-hyprland-snap-shot`) only in its electron-builder release pipeline, so `build:desktop` doesn't produce it. The resource monitor sidecar is in the same position, and `t3code` already builds it separately in `resource-monitor.nix`.
- Under Nix the desktop app runs unpackaged (`electron <libexec>/t3code/apps/desktop`), so `apps/desktop/src/snapShot/DesktopSnapShot.ts` looks for the helper at `<app root>/native/hyprland-snap-shot/target/release/t3-hyprland-snap-shot`, where `<app root>` is `$out/libexec/t3code`.
- `HyprlandCaptureSetup.state()` in `HyprlandSnapShot.ts` requires that bundled copy to be a regular file, and compares the installed helper against it, so it can't be supplied from outside the package.

### Steps to reproduce

1. Install `t3code` on a Hyprland session.
2. Open **Settings → SnapShots** in T3 Code and turn it on.
3. Install the bundled helper when setup asks for it.

### Expected behaviour

Setup installs the helper and offers the shortcut step, as the upstream AppImage and `.deb` builds do.

### Relevant log output
```
Error invoking remote method 'desktop:setup-snap-shot': DesktopSnapShotSetupError: Could not set up Hyprland capture.
```
The helper status message is `The Hyprland capture helper is missing from this build. Update or reinstall T3 Code.`

### Additional context

Building the crate the same way as `resource-monitor.nix` (`sourceRoot = "${t3code-unwrapped.src.name}/native/hyprland-snap-shot"`) and installing its binary to `$out/libexec/t3code/native/hyprland-snap-shot/target/release/t3-hyprland-snap-shot` puts it where 0.0.45 looks for it. The crate builds with `rustPlatform.buildRustPackage` and no extra native dependencies.

Could we please build the helper as part of the package? Happy to send a PR if that sounds good, and if I haven't misread anything.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`

### Notify maintainers

@iamanaws @qweered

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574645
