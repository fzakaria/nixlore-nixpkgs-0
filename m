From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pinta: build does not support webp images
Date: Fri, 05 Dec 2025 16:42:52 +0000
Message-ID: <468167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468167
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Pinta from Nixpkgs fails to open webp images. According to the readme, it needs the optional dependency `webp-pixbuf-loader` to support them, which is included in the Flatpak.

### Steps to reproduce

1. `nix run nixpkgs#pinta -- test.webp`
2. `Pinta: Unsupported file format`

### Expected behaviour

Pinta should be able to open webp images

### Screenshots

https://github.com/user-attachments/assets/27fde48f-afdf-4f52-8bdc-d96fd57b2df2

### Relevant log output
```console
Pinta: Unsupported file format
Failed to load image as BMP image (*.bmp, *.BMP):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as GIF image (*.gif, *.GIF):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as ICNS image (*.icns, *.ICNS):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as ICO image (*.ico, *.ICO):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as PNM image (*.pnm, *.PNM):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as QTIF image (*.qtif, *.QTIF):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as TGA image (*.tga, *.TGA):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as TIFF image (*.tif, *.tiff, *.TIF, *.TIFF):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as XBM image (*.xbm, *.XBM):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as XPM image (*.xpm, *.XPM):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as SVG image (*.svg, *.SVG):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as PNG image (*.png, *.PNG):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as JPEG image (*.jpg, *.jpeg, *.JPG, *.JPEG):
GLib.GException: Unrecognized image file format
   at GdkPixbuf.Pixbuf.NewFromStream(InputStream stream, Cancellable cancellable)
   at Pinta.Core.GdkPixbufFormat.ReadPixbuf(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 73
   at Pinta.Core.GdkPixbufFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/GdkPixbufFormat.cs:line 46
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
Failed to load image as OpenRaster image (*.ora, *.ORA):
System.IO.InvalidDataException: End of Central Directory record could not be found.
   at System.IO.Compression.ZipArchive.ReadEndOfCentralDirectory()
   at System.IO.Compression.ZipArchive..ctor(Stream stream, ZipArchiveMode mode, Boolean leaveOpen, Encoding entryNameEncoding)
   at Pinta.Core.OraFormat.Import(File file) in /build/source/Pinta.Core/ImageFormats/OraFormat.cs:line 45
   at Pinta.Core.WorkspaceManager.OpenFile(File file, Window parent) in /build/source/Pinta.Core/Managers/WorkspaceManager.cs:line 328
```
### Additional context

I assumed the fix would be as simple as adding webp-pixbuf-loader to the runtimeDeps, but this doesn't work. I assume an environment variable needs to be set in the wrapper, but I'm not sure which.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 26.05 (Yarara), 26.05.20251202.418468a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/24m5csamd67j3yh5nxfvkq480hp4fvkn-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468167
