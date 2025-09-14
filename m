From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: navidrome: Jukebox mode does not work
Date: Sun, 14 Sep 2025 10:05:13 +0000
Message-ID: <442873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442873
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

[Navidrome](https://www.navidrome.org/) — an open-source music streaming server — has a [Jukebox mode](https://www.navidrome.org/docs/usage/jukebox/). The Jukebox mode plays the audio on the audio interface connected to the server Navidrome is running on which can be controlled via one of the client applications. The Jukebox mode depends on mpv to play the audio locally.

Currently, mpv is not included in the Navidrome [package](https://github.com/NixOS/nixpkgs/blob/5fadb6f74d9708a2d0c83fc54b12df3e9c7be390/nixos/modules/services/audio/navidrome.nix) but can be added easily:

```nix
services.navidrome = {
  enable = true;
  openFirewall = true;
  settings = {
    Jukebox.Enabled = true;
    MusicFolder = "/var/music";
  };
};
systemd.services.navidrome = {
  path = [ pkgs.mpv ];
};
```

Problem is the systemd service is so locked down that Navidrome can not communicate with mpv. Using the Jukebox mode gives an error (see log below). I tested this with the play:Sub and iSub iOS apps.

I think loosening the systemd service configuration could solve the error, but I don't know enough about systemd services and interprocess communication to know what exactly is needed.

### Steps to reproduce

1. Install Navidrome and enable Jukebox mode as shown above.
2. Install a Navidrome client that supports Jukebox mode (play:Sub or iSub for iOS, Android has numerous other options).
3. Connect the client to the server and use the Jukebox function in the app.
4. On play:Sub it looks like the song plays on the "jukebox" but no sound comes out of the server's audio interface.
5. A timeout error message appears in the Navidrome server log.

### Expected behaviour

The Jukebox mode works and the audio starts playing through the audio interface of the Navidrome server, not the client.

### Relevant log output

The relevant line is near the end: _Error or timeout waiting for control socket_

```console
Sep 13 23:22:44 navidrome[3344]: time="2025-09-13T23:22:44" level=info msg="Now Playing" artist="[Unknown Artist]" player="playSub_iPh>
Sep 13 23:22:49 navidrome[3344]: time="2025-09-13T23:22:49" level=info msg="JukeboxControl request received" action=get requestId=thin>
Sep 13 23:22:49 navidrome[3344]: time="2025-09-13T23:22:49" level=info msg="JukeboxControl request received" action=set requestId=thin>
Sep 13 23:22:49 navidrome[3344]: time="2025-09-13T23:22:49" level=info msg="JukeboxControl request received" action=skip requestId=thi>
Sep 13 23:22:49 navidrome[3344]: time="2025-09-13T23:22:49" level=info msg="Found mpv" path=/nix/store/z45ln4n9ag8s8zfaabxc6frsyfyjbir>
Sep 13 23:22:52 navidrome[3344]: time="2025-09-13T23:22:52" level=error msg="Error or timeout waiting for control socket" error="timeo>
Sep 13 23:22:52 navidrome[3344]: time="2025-09-13T23:22:52" level=warning msg="API: Failed response" endpoint=/rest/jukeboxControl.vie>
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.46, NixOS, 25.05 (Warbler), 25.05.809711.8cd5ce828d5d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/x91rhbn2bwfr8pgna5y8bn2rw327d9w1-nixos-25.05/nixos`

### Notify maintainers

@fsnkty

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442873
