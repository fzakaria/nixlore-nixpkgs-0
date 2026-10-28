From: "anton-rudeshko" <anton-rudeshko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode-desktop: invalid app bundle signature prevents macOS notifications
Date: Wed, 28 Oct 2026 15:24:35 +0000
Message-ID: <580093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580093
X-GitHub-Login: anton-rudeshko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

OpenCode Desktop 2.0.32 starts and works, but does not display macOS notifications or appear in System Settings → Notifications. Its notification settings are enabled, and `Notification.requestPermission()` returns `"granted"`.

Verification of the entire OpenCode.app fails with:

> code has no resources but signature indicates they must be present

This affects both the original app in `/nix/store` and the copy installed by Home Manager's `targets.darwin.copyApps`. Re-signing the installed copy and restarting OpenCode restores notifications.

Affected nixpkgs revision: 5adc50831c259f87faeb09ddf930d43597197473 (nixpkgs-unstable).
Platform: aarch64-darwin, macOS 26.6.2 (25G83).

### Steps to reproduce

1. Obtain opencode-desktop from the affected revision:

    ```sh
    nix build 'github:NixOS/nixpkgs/5adc50831c259f87faeb09ddf930d43597197473#opencode-desktop'
    ```

2. Verify the app bundle:

    ```sh
    codesign --verify --deep --strict --verbose=2 result/Applications/OpenCode.app
    ```

   Verification fails with the error above, before Home Manager is involved.

3. Install the package through Home Manager with `targets.darwin.copyApps.enable = true`. Launch OpenCode, enable its system notifications, and run this in View → Toggle Developer Tools → Console:

    ```js
    await Notification.requestPermission()
    new Notification("OpenCode", { body: "Notification test" })
    ```

   The permission result is "granted", but no notification appears. Task-completion notifications also fail while OpenCode is unfocused. Other applications can display notifications.

### Expected behaviour

The complete app bundle passes signature verification, and OpenCode can request macOS notification permission and display notifications.

### Screenshots

_No response_

### Relevant log output

```console
$ codesign --verify --deep --strict --verbose=2 /nix/store/6k3lp0zbqgrvxhxm2krfzpjyw0g7ddyh-opencode-desktop-2.0.32/Applications/OpenCode.app
/nix/store/6k3lp0zbqgrvxhxm2krfzpjyw0g7ddyh-opencode-desktop-2.0.32/Applications/OpenCode.app: code has no resources but signature indicates they must be present
```

### Additional context

This was observed on the pinned nixpkgs revision above; the latest nixpkgs revision and the official DMG have not been tested.

Verified workaround: quit OpenCode completely, re-sign the writable installed copy, then reopen it:

```sh
codesign --force --deep --sign - "$HOME/Applications/Home Manager Apps/OpenCode.app"
codesign --verify --deep --strict "$HOME/Applications/Home Manager Apps/OpenCode.app"
```

Signature verification then succeeds and notifications work. No files in `/nix/store` were modified.

Possible packaging cause: the recipe disables electron-builder signing with `--config.mac.identity=null`, then uses `darwin.autoSignDarwinBinariesHook`, which processes individual files. This appears insufficient to produce a valid signature for the complete app bundle and its resources. This is a hypothesis based on the recipe and the before/after verification, not a tested upstream packaging fix.

Package recipe: https://github.com/NixOS/nixpkgs/blob/5adc50831c259f87faeb09ddf930d43597197473/pkgs/by-name/op/opencode-desktop/package.nix

Related reports:

- https://github.com/anomalyco/opencode/issues/27868 — unsigned Desktop app after the Electron migration; here the app launches, but bundle verification and notifications fail.
- https://github.com/NixOS/nixpkgs/issues/550300 — CLI signing failure causing SIGKILL, rather than this Desktop symptom.
- https://github.com/anomalyco/opencode/issues/26226 — renderer permission was "denied"; here it is "granted".

This report was prepared with assistance from OpenAI Codex/ChatGPT Desktop with GPT-6 Astra High. I personally observed the missing notifications and confirmed that re-signing the app restored them; Codex performed the signature and packaging checks and helped draft the report.

### System metadata

Output of nix-info -m:

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9+1`
 - nixpkgs: `/nix/store/640irzgl08asrnjly4dspdbx8lz3cvqr-source`

The nixpkgs path above is the default system package set. OpenCode comes from a separate nixpkgs-unstable input pinned to 5adc50831c259f87faeb09ddf930d43597197473.

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@delafthi @DuskyElf @graham33 @xiaoxiangmoe

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580093
