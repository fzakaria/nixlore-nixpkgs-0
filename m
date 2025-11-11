From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak: desktop icons not refreshed when installing with system helper (non root users)
Date: Tue, 11 Nov 2025 09:41:30 +0000
Message-ID: <460620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460620
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When installing a Flatpak application as a non-root user (either via the CLI or using an application like Warehouse), `/var/lib/flatpak/exports/share/icons/hicolor/icon-theme.cache` is not regenerated correctly.

### Steps to reproduce

Run as a non root:
```bash
flatpak install an_app_id
```

The desktop icon is not visible in launcher

### Expected behaviour

The icon of the app should be visible

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I tried to figure out what was going on and found that the Flatpak triggers (for example, [gtk-icon-cache.trigger](https://github.com/flatpak/flatpak/blob/main/triggers/gtk-icon-cache.trigger) don’t work because gtk-update-icon-cache is not in the PATH of the system-helper service.
I wrote a small patch to work around it, but I’m not very happy with it.
There’s another problem with XDG_DATA_DIRS, which is not set correctly, and a third one related to index.theme.

```patch
diff --git a/system-helper/flatpak-system-helper.service.in b/system-helper/flatpak-system-helper.service.in
index d06de8de..e90fa58c 100644
--- a/system-helper/flatpak-system-helper.service.in
+++ b/system-helper/flatpak-system-helper.service.in
@@ -3,7 +3,8 @@ Description=flatpak system helper
 
 [Service]
 BusName=org.freedesktop.Flatpak.SystemHelper
-Environment=XDG_DATA_DIRS=@localstatedir@/lib/flatpak/exports/share/:/usr/local/share/:/usr/share/
+Environment=XDG_DATA_DIRS=/var/lib/flatpak/exports/share/:/usr/local/share/:/usr/share/
+Environment="PATH=/run/current-system/sw/bin/"
 ExecStart=@libexecdir@/flatpak-system-helper
 Type=dbus
 IOSchedulingClass=idle
```

```patch
--- a/triggers/gtk-icon-cache.trigger	2025-08-10 11:23:33.098034915 +0200
+++ b/triggers/gtk-icon-cache.trigger	2025-08-10 11:26:40.312505673 +0200
@@ -1,7 +1,7 @@
 #!/bin/sh
 
 if command -v gtk-update-icon-cache >/dev/null && test -d "$1/exports/share/icons/hicolor"; then
-    cp /usr/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"
+   cp /run/current-system/sw/share/icons/hicolor/index.theme "$1/exports/share/icons/hicolor/"
     for dir in "$1"/exports/share/icons/*; do
         if test -f "$dir/index.theme"; then
             if ! gtk-update-icon-cache --quiet "$dir"; then
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.812554.6faeb062ee4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, rust-overlay"`
 - nixpkgs: `/nix/store/d6891wvkwmzjg2paph543qnz7ly6bi98-nixos-25.05/nixos`

### Notify maintainers

@getchoo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460620
