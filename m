From: "gromif" <gromif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: euphonica: album covers fail to load and are repeatedly cached
Date: Fri, 28 Aug 2026 21:07:23 +0000
Message-ID: <557510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557510
X-GitHub-Login: gromif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Euphonica frequently fails to load album covers.
This appears to affect the album-cover/image handling rather than audio playback.
The problem occurs consistently with the NixOS package, while the same version of Euphonica running inside an Arch Linux Distrobox container works correctly with the same music library.

On NixOS I also observe:
- Album covers being duplicated in the cache
- Covers frequently failing to load
- Repeated Unregistered image. Retrying... messages
- Very slow album-grid scrolling
- The album grid is significantly faster when running Euphonica from Arch Linux/Distrobox
- GdkPixbuf environment
- `GDK_PIXBUF_MODULE_FILE=/nix/store/...-librsvg-2.62.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache`

The loader cache does not contain a WebP loader:
```
$ grep -i webp $GDK_PIXBUF_MODULE_FILE
# no output
```

I initially suspected that the NixOS Euphonica derivation was missing the WebP GdkPixbuf loader. I also tested an overlay adding: `webp-pixbuf-loader` to buildInputs, but the error remained.

### Steps to reproduce

1. Install Euphonica from NixOS/nixpkgs.
2. Start Euphonica and connect it to an MPD server containing a music library with album artwork.
3. Open the album grid and browse/scroll through the library.
4. Observe that some album covers fail to load and that scrolling becomes very slow.
5. Check Euphonica's output/logs.
6. Check the GdkPixbuf loader configuration (no webp).
7. Run the same Euphonica version against the same MPD/music library from an Arch Linux Distrobox container. Album covers load normally and the album grid scrolls smoothly.

### Expected behaviour

Album covers should load normally and should not be repeatedly downloaded/cached or retried.

The same library works correctly when Euphonica is run from an Arch Linux Distrobox container, which suggests this may be related to the NixOS GTK/GdkPixbuf environment or packaging rather than the music library itself.

### Screenshots

_No response_

### Relevant log output

```console
[src/utils.rs:304:17] e = Error {
    domain: gdk-pixbuf-error-quark,
    code: 3,
    message: "Unrecognised image file format",
}
Unregistered image. Retrying...
Unregistered image. Retrying...
Unregistered image. Retrying...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.46, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ww3132d3ajq53n9xx2s8mic73jk91j4r-source`

### Notify maintainers

@paperdigits @aaravrav @doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557510
