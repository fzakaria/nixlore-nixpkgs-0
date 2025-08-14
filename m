From: "mlafois" <mlafois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-keyring: not able to create login keyring (bad path ?)
Date: Thu, 14 Aug 2025 08:27:34 +0000
Message-ID: <433592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433592
X-GitHub-Login: mlafois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

when trying to enable gnome keyring with the options bellow, the service can't start and seem to try to write in a bad location (relative to root dir).

So far I tried with the same result : 

to create/remove the .local/share/keryngs dir (with and without the login.keyring inside)
to remove all pam.services
try to create a new keyring file with seahorse (failed on creation. Message: "No such secret collection at path : /"

It seems that the service is not able to create the login.keyring file. I'm not sure if it is relevant to the bug but the path in the log is questionning me. The service seems indicate " /.local/share/keyrings" it is supposed to be relative to my home or it is indicating the root path (absolute path) ?

I literally read all the topics in reddit and dicourse.nixos and tried a hundred configuration with no result so far. My configuration is not that crazy and should work I think this is why I decided to create an issue.

Regards



### Steps to reproduce

Use the below code in nix configuration : 

```nix
  programs.seahorse.enable = true; # enable the graphical frontend
  environment.systemPackages = with pkgs; [ 
    libsecret 
  ];
  security = {
    polkit.enable = true;
    pam.services ={

      ssdm = {
       enableGnomeKeyring = true;
      };
      hyprland = {
        enableGnomeKeyring = true;
      };
    };
  };
  services.dbus.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.accounts-daemon.enable = true;
```

### Expected behaviour

the service should start normally

### Screenshots

_No response_

### Relevant log output

```console
journalctl -b | grep gnome-keyring


Return : 


août 14 09:57:08 mlanix dbus-broker-launch[1073]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
août 14 09:57:08 mlanix dbus-broker-launch[1073]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.secrets.service'
août 14 09:57:08 mlanix dbus-broker-launch[1073]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.gnome.keyring.service'
août 14 09:57:08 mlanix dbus-broker-launch[1073]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
août 14 09:57:08 mlanix dbus-broker-launch[1073]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.secrets.service'
août 14 09:57:08 mlanix dbus-broker-launch[1073]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.gnome.keyring.service'
août 14 09:57:14 mlanix sddm-helper[1262]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
août 14 09:57:14 mlanix dbus-broker-launch[1302]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
août 14 09:57:14 mlanix dbus-broker-launch[1302]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.secrets.service'
août 14 09:57:14 mlanix dbus-broker-launch[1302]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.gnome.keyring.service'
août 14 09:57:14 mlanix dbus-broker-launch[1302]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
août 14 09:57:14 mlanix dbus-broker-launch[1302]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.freedesktop.secrets.service'
août 14 09:57:14 mlanix dbus-broker-launch[1302]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/50sj4l0yj9ip94khqba7diyn9gb48p6c-gnome-keyring-48.0/share/dbus-1/services/org.gnome.keyring.service'
août 14 09:57:21 mlanix gnome-keyring-daemon[1296]: unable to create keyring dir: /.local/share/keyrings
août 14 09:57:21 mlanix gnome-keyring-daemon[1296]: unable to create keyring dir: /.local/share/keyrings
août 14 09:57:21 mlanix gnome-keyring-daemon[1296]: couldn't write to file: /.local/share/keyrings/login.keyring: No such file or directory
août 14 09:57:21 mlanix gnome-keyring-daemon[1296]: couldn't delete aborted file, data may be lost: /.local/share/keyrings/login.keyring: No such file or directory
août 14 09:57:21 mlanix gnome-keyring-daemon[1296]: couldn't create login keyring: An error occurred on the device
août 14 09:57:21 mlanix gnome-keyring-daemon[1296]: failed to unlock login keyring on startup
août 14 09:57:21 mlanix gnome-keyring-daemon[1955]: discover_other_daemon: 1
```

### Additional context

OS: nixos (no home manager)
DM: SSDM
Compositor: Hyprland


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250804.ce01dae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/store/5jrv34dcsm9zjl666ann69sw5k4rv30w-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/433592
