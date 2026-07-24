From: "hdgarrood" <hdgarrood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wezterm: may not send notifications on macos due to being unsigned
Date: Fri, 24 Jul 2026 11:40:08 +0000
Message-ID: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211
X-GitHub-Login: hdgarrood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

macOS wezterm installed from nixpkgs is not signed by the developer, which means that it is not allowed to send notifications.

On macOS, I think it would be nice to either have nixpkgs redistribute a signed build from upstream, or alternatively add some kind of warning to the nixpkgs package.

### Steps to reproduce

In the default terminal application, run: `nix-shell -p wezterm` and then `wezterm`, which should start a new wezterm window. The following is printed in the original terminal:
```
12:31:13.902  ERROR  wezterm_toast_notification::macos > requestAuthorization status=NO The operation couldn’t be completed. (UNErrorDomain error 1.) None. Note that the application must be code-signed for UNUserNotificationCenter to work
12:31:13.902  ERROR  wezterm_toast_notification::macos > notif failed The operation couldn’t be completed. (UNErrorDomain error 1.) None. Note that the application must be code-signed for UNUserNotificationCenter to work
```

Attempting to send notifications in wezterm, e.g.
```
$ printf "\e]777;notify;%s;%s\e\\" "title" "body"
```

causes nothing to happen.

### Expected behaviour

No such error is printed and the notification is sent (note that it may be necessary to click on the date/time in the top-right of the screen to see the notification to start with).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

» nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.07 MiB unpacked):
  /nix/store/1alffnvp6jsrlzw2jin4njvxilx2pi44-DarwinTools-1
  /nix/store/qkg0bd8sj3hc33dbxsx2nrniczw30bgp-nix-info
copying path '/nix/store/1alffnvp6jsrlzw2jin4njvxilx2pi44-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/qkg0bd8sj3hc33dbxsx2nrniczw30bgp-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/harry/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ylbrql19ngr2wypjiviyx21qvbwpd79z-lix-2.95.1/share`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@SuperSandro2000 @yvnth

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545211
