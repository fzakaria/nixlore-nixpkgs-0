From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Sat, 28 Mar 2026 13:35:00 +0000
Message-ID: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When logging in using greetd+tuigreet into Hyprland, I've noticed my system sometimes unlock the keyring perfectly fine, whereas sometimes the keyring fails to unlock.

`ps -aux | grep gnome-keyring` shows that gnome-keyring is indeed running:
```
~ $ ps -aux | grep gnome-keyring
faaris     14610  0.0  0.0 394668  8900 ?        SLsl 11:01   0:00 /nix/store/r54q19glwzv947la5551pz4lbbq4449b-gnome-keyring-48.0/bin/gnome-keyring-daemon --start --foreground --components=secrets
```
however this executable being run is not the wrapper, which is supposed to be located at `/run/wrappers/bin/gnome-keyring-daemon`. I'm led to believe that this may be related to the problem, but I am not sure.

My greetd config is available [here](https://gitlab.com/fazzi/nixohess/-/blob/main/modules/services/greetd.nix). As far as I know there's nothing out of the ordinary here. The options below are already enabled with gnome-keyring
```nix
security.pam.services = {
  greetd.enableGnomeKeyring = true;
  login.enableGnomeKeyring = true;
};
```
### Steps to reproduce

1. using greetd, gnome-keyring, and seahorse enabled, log in.
2. launch seahorse and check if the keyring is unlocked
3. if keyring is unlocked, reboot and check again
4. you will notice the keyring at some point fail to unlock.

### Expected behaviour

The keyring should be unlocked every time.

### Screenshots

https://github.com/user-attachments/assets/91d32567-b3f9-4733-8d36-d38b9696ba2e

https://github.com/user-attachments/assets/063d1b98-25ba-4beb-bf9b-32df9d373346

### Relevant log output
```console
Mar 28 10:45:59 fazziPC kernel: Initialise system trusted keyrings
Mar 28 10:46:07 fazziPC greetd[1753]: gkr-pam: gnome-keyring-daemon started properly
Mar 28 10:46:44 fazziPC greetd[1808]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Mar 28 10:46:45 fazziPC dbus-broker-launch[2032]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/kbwgh553lxmr4x2932yhqn4x95y26v5p-system-path/share/dbus-1/services/org.gnome.keyring.service'
Mar 28 10:46:45 fazziPC dbus-broker-launch[2032]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/r54q19glwzv947la5551pz4lbbq4449b-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
Mar 28 10:46:45 fazziPC dbus-broker-launch[2032]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/r54q19glwzv947la5551pz4lbbq4449b-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.secrets.service'
Mar 28 10:46:45 fazziPC dbus-broker-launch[2032]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/r54q19glwzv947la5551pz4lbbq4449b-gnome-keyring-48.0/share/dbus-1/services/org.gnome.keyring.service'
Mar 28 10:46:45 fazziPC dbus-broker-launch[2032]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/r54q19glwzv947la5551pz4lbbq4449b-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
Mar 28 10:46:45 fazziPC dbus-broker-launch[2032]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/r54q19glwzv947la5551pz4lbbq4449b-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.secrets.service'
Mar 28 10:46:45 fazziPC dbus-broker-launch[2032]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/r54q19glwzv947la5551pz4lbbq4449b-gnome-keyring-48.0/share/dbus-1/services/org.gnome.keyring.service'
Mar 28 11:01:07 fazziPC gnome-keyring-daemon[14610]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Mar 28 11:01:07 fazziPC gnome-keyring-daemon[14610]: discover_other_daemon: 0
Mar 28 11:01:07 fazziPC gnome-keyring-daemon[14610]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Mar 28 11:01:07 fazziPC systemd[1913]: Created slice Slice /app/dbus-:1.2-org.gnome.keyring.SystemPrompter.
Mar 28 11:01:07 fazziPC systemd[1913]: Started dbus-:1.2-org.gnome.keyring.SystemPrompter@0.service.
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: bus acquired: org.gnome.keyring.SystemPrompter
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: bus acquired: org.gnome.keyring.PrivatePrompter
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: acquired name: org.gnome.keyring.SystemPrompter
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: received BeginPrompting call from callback /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: preparing a prompt for callback /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: calling the PromptReady method on /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: acquired name: org.gnome.keyring.PrivatePrompter
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: returned from the PromptReady method on /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: received PerformPrompt call from callback /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: starting password prompt for callback /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: completed password prompt for callback :1.91@/org/gnome/keyring/Prompt/p2
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: calling the PromptReady method on /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: cancelling active prompting operation for /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: couldn't find the callback for prompting operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: couldn't find the callback for prompting operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: couldn't find the callback for prompting operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: calling the PromptDone method on /org/gnome/keyring/Prompt/p2@:1.91, and ignoring reply
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: received PerformPrompt call from callback /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: couldn't find the callback for prompting operation /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:01:07 fazziPC gcr-prompter[14650]: Gcr: returned from the PromptReady method on /org/gnome/keyring/Prompt/p2@:1.91
Mar 28 11:10:30 fazziPC greetd[30711]: gkr-pam: gnome-keyring-daemon started properly
Mar 28 11:10:31 fazziPC greetd[30809]: gkr-pam: unlocked login keyring
Mar 28 13:30:55 fazziPC systemd[1913]: Started dbus-:1.2-org.gnome.keyring.SystemPrompter@1.service.
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: bus acquired: org.gnome.keyring.PrivatePrompter
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: bus acquired: org.gnome.keyring.SystemPrompter
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: acquired name: org.gnome.keyring.PrivatePrompter
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: acquired name: org.gnome.keyring.SystemPrompter
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: received BeginPrompting call from callback /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: preparing a prompt for callback /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: calling the PromptReady method on /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: returned from the PromptReady method on /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: received PerformPrompt call from callback /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:30:55 fazziPC gcr-prompter[71829]: Gcr: starting password prompt for callback /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: completed password prompt for callback :1.91@/org/gnome/keyring/Prompt/p7
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: calling the PromptReady method on /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: returned from the PromptReady method on /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: received PerformPrompt call from callback /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: couldn't find the callback for prompting operation /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: couldn't find the callback for prompting operation /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: stopping prompting for operation /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: couldn't find the callback for prompting operation /org/gnome/keyring/Prompt/p7@:1.91
Mar 28 13:31:02 fazziPC gcr-prompter[71829]: Gcr: calling the PromptDone method on /org/gnome/keyring/Prompt/p7@:1.91, and ignoring reply
```
### Additional context

Above is `journalctl -b | grep -i keyring`. It claims to have unlocked my keyring when in fact I had to unlock it manually after logging in.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOhEss, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504370
