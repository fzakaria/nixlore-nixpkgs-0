From: "IdaCryze" <IdaCryze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: naps2: failing to save tiff files
Date: Sat, 17 Jan 2026 22:08:39 +0000
Message-ID: <481157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481157
X-GitHub-Login: IdaCryze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

naps2 fails to save tiff files, likely because libtiff is not in the LD_LIBRARY_PATH of naps2 (manually changing that fixes the issue). therefore i would propose adding that to the runtimeDeps attribute.

### Steps to reproduce

1. Scan an image
2. Try to save that as a TIFF

### Expected behaviour

No error

### Screenshots

_No response_

### Relevant log output
```console
System.InvalidOperationException: Could not load library: "libtiff". Error: 
   at static NAPS2.Images.Gtk.LibTiff()+() => { } in /build/source/NAPS2.Images.Gtk/LibTiff.cs:line 27
   at void System.Lazy<T>.ViaFactory(LazyThreadSafetyMode mode)
   at void System.Lazy<T>.ExecutionAndPublication(LazyHelper executionAndPublication, bool useDefaultConstructor)
   at T System.Lazy<T>.CreateValue()
   at T System.Lazy<T>.get_Value()
   at IntPtr NAPS2.Images.Gtk.LibTiff.LoadFunc<T>() in /build/source/NAPS2.Images.Gtk/LibTiff.cs:line 40
   at object NAPS2.Images.Gtk.LibTiff+<>c__4<T>.<Load>b__4_0(?)+() => { } in /build/source/NAPS2.Images.Gtk/LibTiff.cs:line 34
   at TValue NAPS2.Util.CollectionExtensions.Get<TKey, TValue>(Dictionary<TKey, TValue> dict, TKey key, Func<TValue> defaultValue) in /build/source/NAPS2.Internals/Util/CollectionExtensions.cs:line 215
   at T NAPS2.Images.Gtk.LibTiff.Load<T>() in /build/source/NAPS2.Images.Gtk/LibTiff.cs:line 34
   at TIFFOpen_d NAPS2.Images.Gtk.LibTiff.get_TIFFOpen() in /build/source/NAPS2.Images.Gtk/LibTiff.cs:line 51
   at bool NAPS2.Images.Gtk.LibTiffIo.SaveTiff(IList<IMemoryImage> images, string path, TiffCompressionType compression, ProgressHandler progress) in /build/source/NAPS2.Images.Gtk/LibTiffIo.cs:line 19
   at bool NAPS2.ImportExport.Images.SaveImagesOperation.Start(string fileName, Placeholders placeholders, IList<ProcessedImage> images, ImageSettings imageSettings, string overwriteFile, bool batch)+() => { } [0] in /build/source/NAPS2.Lib/ImportExport/Images/SaveImagesOperation.cs:line 74
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-23.05"`
 - channels(admin): `""`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@eliandoran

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481157
