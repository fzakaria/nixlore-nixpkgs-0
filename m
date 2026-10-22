From: "gustav-langer" <gustav-langer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkmanager: ensureProfiles.secrets requires root
Date: Thu, 22 Oct 2026 00:25:57 +0000
Message-ID: <577135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577135
X-GitHub-Login: gustav-langer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `networking.networkmanager.ensureProfiles.secrets` option is supposed to start a secret agent (nm-file-secret-agent) to provide secrets. The agent is started via systemd as root.
However, NetworkManager requires that agents run as the current user, otherwise their secrets will not be used.

Therefore, when using `nmcli connection up <ID>` or using graphical applications like KDE to connect to a network, the secret agent is ignored and no password is found. `sudo nmcli connection up <ID>` works, but is obviously much less nice. (KDE for example, which also provides its own secret agent, correctly runs it as the current user, so it is recognized by NetworkManager.)

This failure is also very hard to understand/debug: from my perspective as a user, I write configuration and it just... doesn't work, without any error message or warning indicating why.

### Steps to reproduce

1. configure a network in `networking.networkmanager.ensureProfiles.profiles` and have some value (like the password) provided by `ensureProfiles.secrets`.
2. rebuild
3. try to activate the connection as a normal user: doesn't work
4. try to activate the connection with `sudo`: works

### Expected behaviour

two things are possible:
1. run nm-file-secret-agent just as the current user. This could break others' configurations that are used to the current behaviour, but would probably fix most graphical environments.
2. run nm-file-secret-agent in a way that works for both root and unprivileged users (either by running the service twice or with some other NetworkManager option I haven't found yet). This should work for everyone.

In any case, document well when it works and when it doesn't, so it's actually clear why a certain setup works or not.

### Screenshots

_No response_

### Relevant log output
```console
[from NetworkManager journal log]
<info>  [1792618925.8831] agent-manager: agent[9ee30e84fefefbdd,:1.2387/nm-file-secret-agent/0]: agent registered
[...]
<debug> [1792618946.0107] agent-manager: agent[5f8fffc1b132fb41,:1.39/org.kde.plasma.networkmanagement/1000]: agent allowed for secrets request [f8b5180e48014171/"<MY_SSID>"/"802-11-wireless-security"]
<debug> [1792618946.0107] agent-manager: agent[9ee30e84fefefbdd,:1.2387/nm-file-secret-agent/0]: agent ignored for secrets request [f8b5180e48014171/"<MY_SSID>"/"802-11-wireless-security"] (uid 0 not required 1000)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.11985.26f4107e47e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/z7wljwvrnj7dxl6srjdg6zw4hdzlgqjz-source`

### Notify maintainers

@lilioid

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577135
