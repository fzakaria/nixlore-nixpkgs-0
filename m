From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linphone: Creates Broken Desktop Entry
Date: Mon, 10 Aug 2026 17:29:17 +0000
Message-ID: <551204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551204
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When linphone runs it creates `~/.local/share/applications/linphone.desktop`. However when this `.desktop` is run it immediately crashes.

This appears to be because the `Exec=` line is broken.

```
Exec=/nix/store/xwc15gvcfa6vhi39p5cvkmcv48np3s71-linphone-desktop-6.2.0/bin/..linphone-wrapped-wrapped %u
```

Changing this line to:

```
Exec=/run/current-system/sw/bin/linphone %u
```

Makes the `.desktop` work. But then it is recreated and crashes after the next start.

### Steps to reproduce

1. Run linphone.
2. Notice that `~/.local/share/applications/linphone.desktop` has been created.
3. Try starting Linphone from the `.desktop`. Notice it crashes.
4. Edit `~/.local/share/applications/linphone.desktop` to work properly.
5. Run linphone.
6. Notice that `~/.local/share/applications/linphone.desktop` has been overwritten to non-working.

### Expected behaviour

Linphone has a global `.desktop` that works properly.

### Screenshots

_No response_

### Relevant log output

```console
 2026-08-10 13:28:09:521 [app] MESSAGE Starting application Linphone (bin: linphone). Version:6.1.0 Os:nixos/26.11 Qt:6.11.1
 2026-08-10 13:28:09:522 [app] MESSAGE "Updating `/home/kevincox/.local/share/applications/linphone.desktop`…"
 2026-08-10 13:28:09:522 [app] MESSAGE "Updating `/home/kevincox/.local/share/applications/linphone.desktop`…"
 2026-08-10 13:28:09:522 [app] DEBUG binpath= "/nix/store/nv4db70zk40axwg1xcw0qsggdip2sng1-linphone-desktop-6.1.0/bin/..linphone-wrapped-wrapped"
 2026-08-10 13:28:09:522 [app] DEBUG exec path autostart set classic package= "/nix/store/nv4db70zk40axwg1xcw0qsggdip2sng1-linphone-desktop-6.1.0/bin/..linphone-wrapped-wrapped"
 2026-08-10 13:28:09:522 [app] MESSAGE Icon already exists in  "/home/kevincox/.local/share/icons/hicolor/scalable/apps/" . It is not replaced.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.11 (Zokor), 26.11pre1049422.f13ff45afd1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8k761gzisch9yal2dvw0w8523dwqzkys-nixos/nixos`



### Notify maintainers


@Naxdy @jluttine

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
GitHub: https://github.com/NixOS/nixpkgs/issues/551204
