From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-vpn: 4.15.2 is built against incompatible proton-vpn-api-core
Date: Sun, 12 Apr 2026 06:28:29 +0000
Message-ID: <509185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509185
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary
In `db956dffb8f312fcb78a24509b4944d040b575f5`, `pkgs/by-name/pr/proton-vpn/linux.nix` packages `proton-vpn` `4.15.2` but pulls unpinned `python3Packages.proton-vpn-api-core`, currently `4.18.0`. That combination crashes on startup.

### Failure
`protonvpn-app` fails with:

```
ImportError: cannot import name 'Location' from proton.vpn.session.servers\n```\n\n`proton-vpn-gtk-app` `v4.15.2` imports `Location` in the server list widget, but `python-proton-vpn-api-core` `4.18.0` does not export `Location` from `proton.vpn.session.servers`.\n\n### Cause\n`pkgs/by-name/pr/proton-vpn/linux.nix` uses:\n\n```nix\ndependencies = with python3Packages; [\n  ...\n  proton-vpn-api-core\n  ...\n];\n```\n\nso the GTK app is coupled to whatever `python3Packages.proton-vpn-api-core` happens to be in the current Python package set, even when that API surface no longer matches the app release.\n\n### Suggested fix\nUse a compatible Proton stack instead of mixing app/core versions from the global Python set. For example:\n\n- bump `python3Packages.proton-vpn-api-core` to a compatible release and ensure `proton-vpn` is rebuilt against that updated Python package set; or\n- pin `proton-vpn` to the exact compatible `proton-vpn-api-core` version.\n\nI locally verified that rebuilding `proton-vpn 4.15.2` against `proton-vpn-api-core 4.19.1` builds cleanly and restores the missing `Location` export surface.\n\nA small `pythonImportsCheck` / smoke import in `proton-vpn` for the server list widget would also catch this class of version skew during build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509185
