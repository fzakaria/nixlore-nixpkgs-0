From: "omentic" <omentic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: triggers duplicate login in graphical session
Date: Mon, 06 Oct 2025 21:05:00 +0000
Message-ID: <449255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449255
X-GitHub-Login: omentic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `immich` service breaks my login on my graphical desktop (KDE). I have the following specified in my configuration.nix:

```nix
  ...
  services.immich = {
    enable = true;
    mediaLocation = "/storage/Pictures/immich";
    accelerationDevices = null;
  };
  users.users.immich.extraGroups = ["video" "render"];
}
```

When booting up my computer, I see the following behavior:
- Boot proceeds as normal and takes me to the KDE login screen.
- Logging in pops up the systemd messages for a little while, then launches the desktop. This is normal.
- After some time (~30 sec?) I get thrown into a new login screen. If I log in right away, the screen freezes after pressing enter and I have to hard reboot to get out of it. If I wait some time, I can log in successfully.

This is rather nasty behavior and prevents me from using my computer with this service...

This behavior only occurs with the lines above present, and occurs consistently. Commenting them out and rebuilding with the rest of my config leads to normal behavior. This is consistent and reproducible (though unfortunately I can't share my full config here).

---

Further, the packaging of immich seems extremely failure-prone. I find in between changing configurations that I have to:
- Stop `immich-server` and `immich-machine-learning-service` and `redis-immich`
- Delete `/var/lib/immich` and `/var/lib/redis-immich`
- Run `sudo -u postgres psql` and drop the `immich` database

Otherwise I hit all sorts of database issues. Advice here would be appreciated.

### Steps to reproduce

I have not tested whether this is reproducible on a system that's not mine. It's reproducible and consistent on my desktop.

1. Add a desktop environment ex. KDE to a configuration.nix.
2. Add the configuration specified above to a configuration.nix.
3. Rebuild, reboot, and attempt to log in graphically. 
4. Log in as soon as it lets you.

You may have to do something to intentionally fuck up the database, like changing or removing `mediaLocation` and rebuilding. I haven't yet narrowed this part down either.

### Expected behaviour

login should only occur once and never hard freeze the computer

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11pre868392.e9f00bd89398`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/apropos/.config/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/home/apropos/.config/kdedefaults/nix/nix.conf:/nix/store/g1l905ydzj3400cc3ql3mnbwfgp3h4pq-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/16nwcff119m2mrbgg80mnr44bs89jbkk-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/apropos/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/apropos/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/apropos/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/apropos/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/f7pqrij3xqwxcsih5qdv22sq8czs3k5g-lix-2.94.0-dev/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@jvanbruegge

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449255
