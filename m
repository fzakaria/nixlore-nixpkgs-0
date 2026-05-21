From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extension-update: selects Marketplace versions that failed validation
Date: Thu, 21 May 2026 19:53:04 +0000
Message-ID: <522773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522773
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py` selects
new extension versions based only on `targetPlatform`, prerelease, and engine
constraints in `find_compatible_extension_version`. It does not check
`validationResultMessage` from the Marketplace API response, so it can pick a
version that failed Marketplace validation (for example a failed virus scan).
Such versions are hidden from the Marketplace web UI and should not be
packaged.

Observed against `vscode-extensions.anthropic.claude-code`: the Marketplace
API returns 2.1.146 entries with
`"validationResultMessage": "{\"results\":[{\"status\":\"failure\",\"source\":\"VirusScanStep\",...`
and `flags: 0`. The Marketplace UI still lists 2.1.145 as current, and 2.1.145
entries have no `validationResultMessage` and `flags: 1` (Validated). The
script picks 2.1.146.

### Steps To Reproduce

1. `./pkgs/by-name/vs/vscode-extension-update/vscode_extension_update.py vscode-extensions.anthropic.claude-code`
2. Observe the script selecting 2.1.146 and rewriting the package to that
   version.

### Expected behavior

Skip Marketplace versions whose `validationResultMessage` reports
`status: failure` and fall back to the next compatible version (2.1.145 in
this case).

### Additional context

Noticed while testing an in-review branch that adds Marketplace signature
verification, where the missing `VsixSignature` asset made the failure
obvious. A fix is in progress and will follow as a PR.

### Notify maintainers

@xiaoxiangmoe

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.6, NixOS, 25.11 (Xantusia), 25.11.11112.687f05a9184c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/6b0lbi34dkg4nrxza7ycppr037w7yi6w-nixos-25.11/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522773
