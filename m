From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: karere: whatsapp QR login not working on Plasma 6
Date: Tue, 05 May 2026 14:53:19 +0000
Message-ID: <516894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516894
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Karere does not render the Whatsapp login QR when trying to login, if launched from Plasma 6 (it works on Gnome). Karere is currently recommended as a replacement for wasistlos (now deprecated and unmaintained).

### Steps to reproduce

Login to Plasma, launch Karere.

### Expected behaviour

Karere showing the QR code to login to Whatsapp via mobile.

### Screenshots

https://github.com/user-attachments/assets/858694c3-d32b-4d37-a368-ca90bbb77d9c

### Relevant log output
```console
(karere:16717): Adwaita-WARNING **: 21:15:16.764: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
[2026-05-04T19:15:16Z ERROR karere::window::imp] Failed to ensure default account: invalid type: null, expected f64 at line 12 column 22
(karere:16717): Gsk-WARNING **: 21:15:16.872: The new GL renderer has been renamed to gl. Try GSK_RENDERER=help
GStreamer element appsink not found. Please install it.
```
### Additional context

I've tried some AI-assisted troubleshooting, and the problem seems to be related to GST and its plugins.

It does NOT work if you add the packages along with Karere:
```
environment.systemPackages = with pkgs; [
  karere
  gst_all_1.gst-plugins-base   # appsink lives here
  gst_all_1.gst-plugins-good
  gst_all_1.gst-plugins-bad    # WebRTC, various codecs WebKit needs
];
```
it DOES work if you do an overlay and add them as build inputs:
```
nixpkgs.overlays = [
  (final: prev: {
    karere = prev.karere.overrideAttrs (old: {
      buildInputs = (old.buildInputs or []) ++ (with final.gst_all_1; [
        gst-plugins-base
        gst-plugins-good
        gst-plugins-bad
      ]);
    });
  })
];
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@MarcelCoding @Aleksanaa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516894
