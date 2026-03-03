From: "abcsds" <abcsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] labrecorder: init at 1.17.1
Date: Tue, 03 Mar 2026 16:15:18 +0000
Message-ID: <496260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496260
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Things done

- [x] Built on platform(s)
   - [x] x86_64-linux
   - [ ] aarch64-linux
   - [ ] x86_64-darwin
   - [ ] aarch64-darwin
- [x] For non-Linux: Is sandboxing enabled in nix.conf? (sandbox = true)
- [ ] Tested, as applicable:
   - [ ] NixOS test(s)
   - [ ] and/or package tests
   - [x] Executed by ./result/bin/LabRecorderCLI --help
- [x] Tested compilation of all packages that depend on this change using nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
- [x] Tested basic functionality of all binary files (usually in ./result/bin/)
- [ ] Release Notes
   - [ ] (Package updates) Added a release notes entry if the change is major or breaking
   - [ ] (Module updates) Added a release notes entry if the change is significant
   - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits CONTRIBUTING.md

---

### Change summary

Initialize \`labrecorder\` (Lab Streaming Layer multi-stream recorder) at upstream v1.17.1.

Records data from any combination of LSL streams (EEG, gaze, motion, etc.) into the XDF container format, alongside optional CSV exports. Provides a Qt6 GUI (\`LabRecorder\`) and a headless command-line variant (\`LabRecorderCLI\`).

Ships a freedesktop \`.desktop\` entry via \`copyDesktopItems\` + \`makeDesktopItem\` under the **Science** category so the GUI is discoverable in desktop application menus.

\`meta.mainProgram = "LabRecorder"\` (the GUI binary). Enables \`strictDeps\` and \`__structuredAttrs\` per nixpkgs-vet NPV-164 / NPV-166.

Upstream release notes: https://github.com/labstreaminglayer/App-LabRecorder/releases/tag/v1.17.1

### \`nixpkgs-review wip\` output

\`N = 1\` rebuild (labrecorder itself — new leaf package, no reverse dependencies). 1 built, 0 failed on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496260
base-commit: 29f052d489cf0098697c1f09f6fbde225561f142
