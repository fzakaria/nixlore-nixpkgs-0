From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qcad: fix icon attribute in desktop file for proper display
Date: Fri, 16 Jan 2026 12:02:40 +0000
Message-ID: <480678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480678
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description of changes
Fix the `Icon` field in `qcad.desktop` to make the application icon display correctly in desktop environments (e.g. GNOME).

The original `Icon` value pointed to a non-standard path/name, which caused the icon to be missing. This patch changes it to `Icon=qcad`, leveraging the system's default icon search paths (the icon file is already installed to `${out}/share/icons/hicolor/scalable/apps/qcad.svg` in the existing build logic).

### Type of change
- [x] **Packaging/porting change** (no code changes to the upstream software, only fixes to the Nix package configuration)

### Testing done
1. Built the package locally with `nix build .#qcad`
2. Verified the patched `qcad.desktop` file: `cat ./result/share/applications/qcad.desktop | grep Icon` outputs `Icon=qcad`
3. Launched QCAD from the desktop application menu and confirmed the icon displays correctly

### Patch details
- Only modifies the `Icon` field, no other unintended changes to the desktop file.

### Checklist (for reviewer)
- [ ] Package builds successfully
- [ ] Icon displays correctly in desktop environments
- [ ] No regressions in QCAD functionality

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480678
base-commit: ce89c6ba5dbb1ec44e73bdef75c6ec30eb4249ff
