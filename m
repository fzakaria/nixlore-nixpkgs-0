From: "kido5217" <kido5217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ida-free: file dialog aborts ("Settings schema 'org.gtk.Settings.FileChooser' is not installed")
Date: Sat, 26 Sep 2026 20:22:50 +0000
Message-ID: <567237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567237
X-GitHub-Login: kido5217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

The same wrapper is on master (`pkgs/by-name/id/ida-free/package.nix:142`).

### Describe the bug

Opening a file dialog in `ida-free` 9.3 aborts the process:
```
GLib-GIO-ERROR **: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```
`ida-free` bundles Qt's GTK3 platform theme (`plugins/platformthemes/libqgtk3.so`). On GNOME, Qt selects it and the file dialog goes through GTK3, which needs its own GSettings schemas. The wrapper sets only `QT_PLUGIN_PATH`, so gtk3's schemas (`share/gsettings-schemas/gtk+3-3.24.52/glib-2.0/schemas`) are not on `XDG_DATA_DIRS`, and GLib aborts instead of opening the dialog.

### Steps to reproduce

1. Install `ida-free` (unfree) on a GNOME session and run `ida`.
2. Open any file dialog, e.g. select the license file on first start.
3. `ida` aborts with the error above.

### Expected behaviour

The file dialog opens; no abort.

### Relevant log output
```console
(ida:440503): GLib-GIO-ERROR **: 22:54:49.552: Settings schema 'org.gtk.Settings.FileChooser' is not installed
fish: Job 1, 'ida' terminated by signal SIGABRT (Abort)
```
### Additional context

Workaround until fixed (no revision pinning needed):
```sh
GTK3=$(nix-build '<nixpkgs>' -A gtk3 --no-out-link)   # or: nix eval --raw nixpkgs#gtk3
SCHEMAS=$(find "$GTK3/share/gsettings-schemas" -mindepth 1 -maxdepth 1 -type d -print -quit)
export XDG_DATA_DIRS="$SCHEMAS:$XDG_DATA_DIRS"
ida
```
Suggested fix, same as the merged qtractor change (#561668):
```nix
wrapProgram $IDADIR/ida --prefix QT_PLUGIN_PATH : $IDADIR/plugins/platforms \
  --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
```
Related: #560672 (josm, same fix), #562732 (unwrapped GTK apps see no GSettings schemas).

AI assistance: this report was drafted with opencode (DeepSeek V4.1 Flash) and reviewed by the submitter before posting.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.05 (Yarara), 26.05.20260925.f5c082a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/q6zfrswar6d0fkihnxc198vmkdxrmvq5-source`
```
### Notify maintainers

@msanft

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a duplicate of an existing issue.
- [X] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [X] I assert that I have read the automation/AI policy and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567237
