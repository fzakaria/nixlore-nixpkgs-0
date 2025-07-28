From: "Soren90" <Soren90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: Browser source codecs missing
Date: Mon, 28 Jul 2025 18:38:42 +0000
Message-ID: <429162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429162
X-GitHub-Login: Soren90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm using [MediaMTX](https://github.com/bluenviron/mediamtx) in a browser source and I get the following errors depending on protocol:
WebRTC: Error: codecs not supported by client, retry in some seconds
RTMP: stream makes use of codes which are not compatible with this browser or oprative system

This works fine with the flatpak version.

### Steps to reproduce

Nix:
```
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi #optional AMD hardware acceleration
      obs-gstreamer
      obs-vkcapture
    ];
  };
```
(Same issue with just installing the package rather than using the module)

Start OBS, Create a browser source: URL: twitch.tv

(No video, but in flatpak version it plays fine)

### Expected behaviour

Video should play

### Screenshots

about gpu

nix:
https://github.com/user-attachments/assets/3ac25017-f057-47a6-946f-0e21f3872510

Flatpak:
https://github.com/user-attachments/assets/46d7c671-adfc-4c62-ad9a-7cfda7205dbf

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.806304.dfcd5b901dba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/jbmdzcibgc4mmcp8i32v2a9164nmv0nh-nixos-25.05.806304.dfcd5b901dba/nixos`

### Notify maintainers

@jb55 @materusPL @fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429162
