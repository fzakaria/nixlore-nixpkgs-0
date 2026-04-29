From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: nss/xdg-open issue - cant open links (again)
Date: Wed, 29 Apr 2026 21:06:44 +0000
Message-ID: <514859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514859
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Clicking a link in `discord` silently fails to open Firefox. Firefox's launch crashes with an `XPCOMGlueLoad` error because Discord's wrapper exports a bundled `nss-3.112.3` on `LD_LIBRARY_PATH`, and that environment is inherited by `xdg-open` and ultimately by the Firefox child. Firefox 150.0 needs the `NSS_3.113` symbol (only present in `nss >= 3.113`, e.g. nixpkgs `nss_latest` at 3.123), so libxul fails to relocate against the older bundled libnss3.

This is the same failure shape as the historically-closed issues #78961, #108995, #118432, retriggered by the Firefox 150.0 bump moving its NSS requirement to 3.113 while `pkgs.discord` still pins the default `nss` (3.112.3).

### Steps to reproduce

1. NixOS 26.05 (`nixos-unstable`), Plasma 6 / Wayland.
2. Have both `pkgs.discord` (0.0.130/0.0.134) and `pkgs.firefox` (150.0) installed; Firefox set as default browser.
3. From a working `xdg-open` baseline:
```
$ xdg-open https://example.com   # opens Firefox fine
```
4. Launch Discord, click any link in chat.
5. Nothing opens. Firefox's systemd user unit fails.

### Expected behaviour

Discord opens the link in the default browser, like `xdg-open` does from a normal shell.

### Screenshots

_No response_

### Relevant log output

```console
Journal (`journalctl --user -f`) shows Discord asking systemd to start Firefox, then Firefox aborts during glue-load:


systemd[]: Started Firefox - Web Browser.
firefox[]: XPCOMGlueLoad error for file /nix/store/-firefox-150.0/lib/firefox/libxul.so:
firefox[]: /nix/store/-nss-3.112.3/lib/libnss3.so: version `NSS_3.113' not found
(required by /nix/store/-firefox-150.0/lib/firefox/libxul.so)
firefox[]: Couldn't load XPCOM.
systemd[]: app-firefox@.service: Main process exited, code=exited, status=255/EXCEPTION
```

### Additional context

_No response_

### System metadata

```
- system: "x86_64-linux"
- host os: Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05pre987561.1c3fe55ad329
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.34.6
- channels(root): "nixos, nixos-unstable"
```

### Notify maintainers

@Artturin @FlameFlag @Infinidoge @jopejoe1 @Scrumplex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514859
