From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rTorrent: invalid option name : enum:11 name:'info'
Date: Fri, 06 Nov 2026 07:33:31 +0000
Message-ID: <583902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583902
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

As of my last update, the config file being generated for rTorrent seems to be incorrect.

```
Nov 06 01:59:57 uWebServer systemd[1]: Starting rTorrent system service...
Nov 06 01:59:58 uWebServer systemd[1]: Started rTorrent system service.
Nov 06 01:59:58 uWebServer rtorrent[2072]: rtorrent: caughtN7torrent11input_errorE : Failed to parse command line option: Error in option file: /nix/store/hmm0dxhrlh5fbiy8zxx8sfzjaxjrj6vj-rtorrent.rc:60: invalid option name : enum:11 name:'info'
Nov 06 01:59:58 uWebServer systemd[1]: rtorrent.service: Main process exited, code=exited, status=255/EXCEPTION
```

Which seems to be referring to this line:

`log.add_output = "info", "log"`



### Steps to reproduce

https://github.com/Krutonium/NewNix/blob/bc40ff53f1473ada37aed5bc87c7df07da16a3ad/enabled/services/rtorrent.nix

With this config, which uses `multiverse` to essentially replace the package and service definition with the version from `unstable` - Also adds php and other odds and ends to make plugins work.

### Minimal reproducer

```nix

```

### Expected behaviour

rTorrent starts

### Screenshots

_No response_

### Relevant log output

```console
✔ >>  sudo journalctl -fu rtorrent.service
Nov 06 01:59:57 uWebServer systemd[1]: rtorrent.service: Scheduled restart job, restart counter is at 4.
Nov 06 01:59:57 uWebServer systemd[1]: Starting rTorrent system service...
Nov 06 01:59:58 uWebServer systemd[1]: Started rTorrent system service.
Nov 06 01:59:58 uWebServer rtorrent[2072]: rtorrent: caughtN7torrent11input_errorE : Failed to parse command line option: Error in option file: /nix/store/hmm0dxhrlh5fbiy8zxx8sfzjaxjrj6vj-rtorrent.rc:60: invalid option name : enum:11 name:'info'
Nov 06 01:59:58 uWebServer systemd[1]: rtorrent.service: Main process exited, code=exited, status=255/EXCEPTION
Nov 06 01:59:58 uWebServer systemd[1]: rtorrent.service: Failed with result 'exit-code'.
Nov 06 01:59:58 uWebServer systemd[1]: rtorrent.service: Scheduled restart job, restart counter is at 5.
Nov 06 01:59:58 uWebServer systemd[1]: rtorrent.service: Start request repeated too quickly.
Nov 06 01:59:58 uWebServer systemd[1]: rtorrent.service: Failed with result 'start-limit-hit'.
Nov 06 01:59:58 uWebServer systemd[1]: Failed to start rTorrent system service.
```

### Additional context

Seems to be on version 0.16.26 (I can see 27 is in the pipeline on unstable but unstable has not yet advanced)

### System metadata

✔ >>  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.20261102.7dcdd87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2xl4y8v0mpkqbvxdra2c0ci02w8mczyy-source`


### Notify maintainers


@thiagokokada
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
GitHub: https://github.com/NixOS/nixpkgs/issues/583902
