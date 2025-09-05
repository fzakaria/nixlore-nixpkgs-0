From: "haku" <haku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: spell checker dictionary URLs 404
Date: Fri, 05 Sep 2025 11:26:52 +0000
Message-ID: <440394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440394
X-GitHub-Login: haku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The `signal-desktop` package fails to download dictionary files.  The URLs it tries to fetch seem to 404.  If i use the `signal-desktop-bin` they are donwloaded successfully.

Using Electron debugging to get the netlog (`--log-net-log`), it is trying download these 2 files, both of which 404:
- https://updates.signal.org/desktop/hunspell_dictionaries/36.7.3/en-gb-10-1.bdic
- https://updates.signal.org/desktop/hunspell_dictionaries/36.7.3/en-us-10-1.bdic

For comparison, signal-desktop-bin downloaded these 2 files successfully:
- https://updates.signal.org/desktop/hunspell_dictionaries/36.3.2/en-gb-10-1.bdic
- https://updates.signal.org/desktop/hunspell_dictionaries/36.3.2/en-us-10-1.bdic

### Steps to reproduce

$ nix-shell -p signal-desktop
$ export LANGUAGE=en_GB:en
$ signal-desktop --log-net-log=/tmp/netlog


### Expected behaviour

Dictionary files are downloaded to ~/.config/Signal/Dictionaries

### Screenshots

_No response_

### Relevant log output

```console
{"level":50,"time":"2025-09-05T09:20:58.924Z","msg":"[app/main] spellcheck: dictionary download failure: en-GB"}
{"level":50,"time":"2025-09-05T09:20:58.925Z","msg":"[app/main] spellcheck: dictionary download failure: en"}
```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250809.c5f08b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/98gzmfn1rhwhia8z7jy17b40553gks90-source`

### Notify maintainers

@marcin-serwin @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440394
