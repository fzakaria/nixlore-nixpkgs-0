From: "zaviro" <zaviro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tauon: desktop entry fails because tauonmb executable is renamed to tauon
Date: Wed, 09 Sep 2026 12:32:28 +0000
Message-ID: <561589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561589
X-GitHub-Login: zaviro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Launching Tauon through its installed desktop entry does nothing because the desktop entry executes `tauonmb`, while the nixpkgs package renames that executable to `tauon`.

A desktop launcher such as Noctalia reports:

```
failed to execute 'tauonmb': No such file or directory
launcher activate: failed to launch 'tauonmb'
```

Launching `tauon` directly works.

## Steps to reproduce

With `pkgs.tauon` installed:

```console
$ ls "$(dirname "$(command -v tauon)")" | grep '^tauon'
tauon

$ grep '^Exec=' /etc/profiles/per-user/$USER/share/applications/tauonmb.desktop | head -1
Exec=tauonmb %U

$ command -v tauonmb
# no output
```

Then select Tauon from an application launcher that follows the desktop entry.

## Expected behavior

The installed desktop entry should execute an available command and launch Tauon.

## Cause

The package renames the Python-generated executable:

```nix
mv $out/bin/tauonmb $out/bin/tauon
```

It then installs upstream's desktop entry unchanged:

```nix
install -Dm755 extra/tauonmb.desktop $out/share/applications/tauonmb.desktop
```

Upstream v12.0.0 consistently defines the GUI script as `tauonmb` and uses `Exec=tauonmb %U` in the desktop entry. The nixpkgs-only rename therefore leaves the main desktop action pointing at a nonexistent executable.

Possible fixes include keeping a compatibility symlink named `tauonmb`, or patching the installed desktop entry to use `tauon`.

## Metadata

- NixOS: `26.11.20260903.0968519 (Zokor)`
- Tauon: `12.0.0`
- nixpkgs revision: `0954f7ee2f6bb3dc7d4e3d0d8bcb8fd4bde4cfc5`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561589
