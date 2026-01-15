From: "FriederHannenheim" <FriederHannenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak-builder: Building flatpaks with svg icons fails
Date: Thu, 15 Jan 2026 09:12:34 +0000
Message-ID: <480303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480303
X-GitHub-Login: FriederHannenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Flatpak-builder fails with
```
error: /home/fried/projects/musicfetch-ng/builddir/export/share/icons/hicolor/scalable/apps/net.fhannenheim.musicfetch.svg is not a valid icon: Format not recognized
```
because gdk-pixbuf does not include svg support by default. This command will work on KDE or XFCE because the NixOS modules for these desktop environments set
```nix
programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];
```

But fails on other environments because gdk-pixbuf cannot load the svg. This could be fixed by adding librsvg to gdk-pixbuf.modulePackages for all environments or by wrapping flatpak-builder and setting GDK_PIXBUF_MODULE_FILE

### Steps to reproduce

- Be on NixOS with `programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];` not set
- Have flatpak and flatpak-builder installed 
```bash
flatpak remote-add --if-not-exists --user flathub https://dl.flathub.org/repo/flathub.flatpakrepo
git clone https://github.com/flathub/io.github.cosmic_utils.camera.git
cd io.github.cosmic_utils.camera/
flatpak-builder --force-clean --user --install builddir io.github.cosmic_utils.camera.yml --install-deps-from=flathub
``` 

### Expected behaviour

The flatpak builds correctly

### Screenshots

_No response_

### Relevant log output

```console
Running appstreamcli compose
Only accepting components: io.github.cosmic_utils.camera, io.github.cosmic_utils.camera.desktop
Processing directory: /home/fried/projects/musicfetch-ng/io.github.cosmic_utils.camera/.flatpak-builder/rofiles/rofiles-i0COQ0/files
Composing metadata...
Run failed, some data was ignored.
Errors were raised during this compose run:
general
  E: filters-but-no-output

io.github.cosmic_utils.camera
  E: file-read-error
Refer to the generated issue report data for details on the individual problems.
Error: ERROR: appstreamcli compose failed: Child process exited with code 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`

### Notify maintainers

@arthsmn 
@bobby285271 @dasj19 @hedning @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480303
