From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: uses vendored exiftool, fails to read jxl meta data
Date: Fri, 19 Jun 2026 14:56:42 +0000
Message-ID: <533316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533316
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Immich uses the vendored ExifTool binary and consequently fails to read metadata from jxl images.

I've found that some effort has already been made in nixpkgs to force Immich to use the ExifTool binary provided by NixOS. However, simply deleting the `node_modules/.pnpm/node_modules/exiftool-vendored.pl` symlink is no longer sufficient, as the npm package now ships its own binary.

Removing both the binary and the `exiftool-vendored.pl` package feels more like an upstream workaround than a clean solution. Instead, we could consider one of the following approaches:

1. Propose a change to `exiftool-vendored` that directly triggers the ["last ditch"](https://github.com/photostructure/exiftool-vendored.js/blob/6105e9fc975a0408e15f210640cecb657d4229d5/src/ExiftoolPath.ts#L94) fallback mechanism, similar to how the `SHARP_FORCE_GLOBAL_LIBVIPS` option works.
2. Propose a change to immich to keep `exiftool-vendored.pl` as an [optional dependency](https://github.com/immich-app/immich/blob/62b00a1f26856845bc9005bb2dabf36ff478e358/.pnpmfile.cjs#L13).
3. Keep the vendored version and fix it properly by making Brotli available, then remove the nixpkgs ExifTool dependency altogether.

### Steps to reproduce

1. Click on the bottom left corner on the server version
2. Compare ExifTool version (as of writing vendored: 13.53, NixOS: 13.59)

or

1. Import a jxl image
2. Check if immich was able to correctly read metadata like the original creation date

or

1. Import a jxl image
2. Check debug log for `Warning: 'Install IO::Uncompress::Brotli to decode Brotli-compressed metadata'`

### Expected behaviour

The correct exiftool binary is used and immich is able to read jxl image meta data.

### Screenshots

https://github.com/user-attachments/assets/8d61fb65-ce09-46e8-9d6c-0c078b74fe7f

### Relevant log output
```console

```
### Additional context

Current workaround:
```nix
services.immich.package = pkgs.immich.overrideAttrs (finalAttrs: prevAttrs: {
  postInstall = (prevAttrs.postInstall or "") + ''
    find $out/lib/node_modules -type l -name "exiftool-vendored.pl" -delete
    find $out/lib/node_modules -type d -name "exiftool-vendored.pl@*" -exec rm -rf {} +
    find $out/lib/node_modules -type f -path "*/node_modules/.bin/exiftool" -delete
  '';
});`
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.1947.a0374025a863`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05, nixos-hardware"`
 - nixpkgs: `/nix/store/rdqvmws9k0ia6h2v27csqmcs0pb3alrj-nixos-26.05/nixos`

### Notify maintainers

@jvanbruegge

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533316
