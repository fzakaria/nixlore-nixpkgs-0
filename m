From: "AprilGrimoire" <AprilGrimoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtile: X11 and Wayland sessions have identical names in LightDM
Date: Mon, 12 Oct 2026 11:39:29 +0000
Message-ID: <573162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573162
X-GitHub-Login: AprilGrimoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Stable 26.05, revision `6fcc160353f63555b560f25588925133c8f61f2a`. The same installation code is also present on nixpkgs master.

### Describe the bug

LightDM shows two session entries named **Qtile**, with no visible distinction between the X11 and Wayland backends.

The installed files `share/xsessions/qtile.desktop` and `share/wayland-sessions/qtile.desktop` both contain:

```ini
Name=Qtile
Exec=qtile start
```

### Steps to reproduce

Build the package and inspect the two session files:

```sh
qtile=$(nix build --no-link --print-out-paths github:NixOS/nixpkgs/master#python3Packages.qtile.out)
for session in xsessions wayland-sessions; do
  printf '%s\n' "$session/qtile.desktop"
  sed -n '/^Name=/p;/^Exec=/p' "$qtile/share/$session/qtile.desktop"
done
```

Both files report the identical `Name` and `Exec` values above. The stock NixOS LightDM configuration reads both session directories, so the two labels are indistinguishable in its session chooser.

### Expected behaviour

The entries should distinguish the backends, for example **Qtile (X11)** and **Qtile (Wayland)**.

### Additional context

The cause is the package's [`postInstall` block](https://github.com/NixOS/nixpkgs/blob/6fcc160353f63555b560f25588925133c8f61f2a/pkgs/development/python-modules/qtile/default.nix#L211-L214), which installs `resources/qtile-generic.desktop` into both directories. The [master package definition](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/qtile/default.nix) still does this.

Qtile 0.37.1 already ships a [Wayland desktop file](https://github.com/qtile/qtile/blob/v0.37.1/resources/qtile-wayland.desktop) with `Name=Qtile (Wayland)` and `Exec=qtile start -b wayland`. Using the backend-specific files, with executable paths adapted for Nix, would preserve that distinction. [qtile/qtile#6058](https://github.com/qtile/qtile/pull/6058) proposes a related change for Qtile's own flake.

### System metadata

- Package: Qtile 0.37.1
- System: x86_64-linux
- NixOS: 26.05.20261010.6fcc160
- Kernel: 6.18.55
- Nix: 2.34.8

AI assistance: The issue was discovered by a human. OpenAI Codex assisted with investigation, verification, and drafting this report. Verification included inspecting the installed session files and reproducing the unchanged nixpkgs install commands in a fresh output directory.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573162
