From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/music-assistant: declared providers not installed due to missing dependencies
Date: Mon, 08 Sep 2025 08:12:56 +0000
Message-ID: <441144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441144
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When declaring a list of providers using services.music-assistant.providers, some providers fail to be activated within Music Assistant with the following error:
- Player provider: snapserver
> [Errno2] No such file or directory 'snapserver'.

- Music provider: soundcloud
> Missing dependencies for provider soundcloud.

### Steps to reproduce
```nix
services = {
    music-assistant = {
      enable = true;
      package = pkgsUnstable.music-assistant;
      providers = [
        "audiobookshelf"
        "deezer"
        "dlna"
        "filesystem_local"
        "hass"
        "hass_players"
        "jellyfin"
        "musicbrainz"
        "radiobrowser"
        "snapcast"
        "soundcloud"
      ];
    };
  };
```
### Expected behaviour

Enabled provider should be ready to configure and use in the Music Assistant interface

### Screenshots

https://github.com/user-attachments/assets/d14ae511-21e7-4f6c-a4f8-8908e5c2e779

https://github.com/user-attachments/assets/07981d9f-47ed-477a-959e-e1884a35c012q

### Relevant log output
```console
Sep 05 12:30:37 rpi4 mass[590655]: 2025-09-05 12:30:37.123 ERROR (MainThread) [music_assistant.webserver] Error handling message: config/providers/save: [Errno 2] No such file or directory: 'snapserver'
Sep 05 12:31:04 rpi4 mass[590655]: 2025-09-05 12:31:04.099 ERROR (MainThread) [music_assistant.webserver] Error handling message: config/providers/get_entries: Missing dependencies for provider soundcloud.
Sep 05 12:31:49 rpi4 mass[590655]: 2025-09-05 12:31:49.683 ERROR (MainThread) [music_assistant.webserver] Error handling message: config/providers/save: Missing dependencies for provider soundcloud.
Sep 05 12:36:08 rpi4 mass[590655]: 2025-09-05 12:36:08.610 ERROR (MainThread) [music_assistant.webserver] Error handling message: config/providers/get_entries: Missing dependencies for provider soundcloud.
Sep 05 12:36:17 rpi4 mass[590655]: 2025-09-05 12:36:17.760 ERROR (MainThread) [music_assistant.webserver] Error handling message: config/providers/save: Missing dependencies for provider soundcloud.
Sep 05 12:36:44 rpi4 mass[590655]: 2025-09-05 12:36:44.395 ERROR (MainThread) [music_assistant.webserver] Error handling message: config/providers/get_entries: [Errno 2] No such file or directory: 'snapserver'
```
### Additional context

Music Assistant server version: 2.5.5

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.05 (Warbler), 25.05.20250811.ddae11e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/jc20fn62lhbsjmhji3pjji3dq7n73m3k-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441144
