From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluxcd: rewrite update script to use nix-update
Date: Sat, 02 May 2026 03:58:08 +0000
Message-ID: <515726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515726
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reimplements the fluxcd update script using nix-update.
The manifests hash logic is computed using the version info from the package.nix, similar to the fetchZip.
nix-update updates the file if possible.

The previous script's grep-based vendor hash extraction (`grep "got:" | cut -d: -f2`)
can fail (maybe the Nix error output format is not always reliable?)

Logs from r-ryantm, show this has prevented some automated PRs:
- [2026-03-01.log](https://r.ryantm.com/log/fluxcd/2026-03-01.log) — `Update failed. VENDOR_HASH is empty.`
- [Full log index](https://r.ryantm.com/log/fluxcd/)
- Last successful r-ryantm PR: [#450624](https://github.com/NixOS/nixpkgs/pull/450624) (Oct 2025)

some comparable update scripts are: adguardhome, helix, perses, and viddy

one improvement is that the old script used to log the GITHUB_TOKEN.
now the script doesn't touch it directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515726
base-commit: a985801a300eb32354628a5b8018dbd8cfb3fd7a
