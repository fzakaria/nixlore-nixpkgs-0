From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minikube: docker driver doesn't work
Date: Tue, 03 Mar 2026 11:08:16 +0000
Message-ID: <496177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496177
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`minikube start --driver=docker` fails to run

### Steps to reproduce

Run `minikube start --driver=docker` with the following docker config
```
docker = {
        enable = true;
        enableOnBoot = false;
        package = pkgs.docker;
        rootless = {
                enable = true;
                package = pkgs.docker;
                setSocketVariable = true;
        };

        autoPrune = {
                enable = true;
                persistent = true;
                randomizedDelaySec = "15min"; 
                dates = "monthly";
        };

        daemon.settings = {
                dns = [ "8.8.8.8" "1.1.1.1" ];
        };
};
```

### Expected behaviour

Should successfully create the nodes

### Screenshots

_No response_

### Relevant log output

```console
❯ minikube start --driver=docker
😄  minikube v1.37.0 on Nixos 25.11
    ▪ MINIKUBE_WANTUPDATENOTIFICATION=false
✨  Using the docker driver based on user configuration
📌  Using rootless Docker driver
👍  Starting "minikube" primary control-plane node in "minikube" cluster
🚜  Pulling base image v0.0.48 ...
🔥  Creating docker container (CPUs=2, Memory=7900MB) ...
✋  Stopping node "minikube"  ...
🛑  Powering off "minikube" via SSH ...
🔥  Deleting "minikube" in docker ...
🤦  StartHost failed, but will try again: creating host: create: creating: prepare kic ssh: copying pub key: docker copy /tmp/tmpf-memory-asset2883911003 into minikube:/home/docker/.ssh/authorized_keys, output: Error response from daemon: remount-ro /home/leha44581/.local/share/docker/overlay2/24fa71ba1637a01596d09713523fff98c6aa73225624235f9f7e4a5f6fdc3a66/merged/usr/lib/modules, flags: 0x5021: operation not permitted
: exit status 1
🔥  Creating docker container (CPUs=2, Memory=7900MB) ...
😿  Failed to start docker container. Running "minikube delete" may fix it: creating host: create: creating: prepare kic ssh: copying pub key: docker copy /tmp/tmpf-memory-asset2088107435 into minikube:/home/docker/.ssh/authorized_keys, output: Error response from daemon: remount-ro /home/leha44581/.local/share/docker/overlay2/441e3a6274fad82e3fe5a5ee0d4a57625057e44fbbed8050eb9335a3ea892f53/merged/usr/lib/modules, flags: 0x5021: operation not permitted
: exit status 1

❌  Exiting due to GUEST_PROVISION_CP_PUBKEY: Failed to start host: creating host: create: creating: prepare kic ssh: copying pub key: docker copy /tmp/tmpf-memory-asset2088107435 into minikube:/home/docker/.ssh/authorized_keys, output: Error response from daemon: remount-ro /home/leha44581/.local/share/docker/overlay2/441e3a6274fad82e3fe5a5ee0d4a57625057e44fbbed8050eb9335a3ea892f53/merged/usr/lib/modules, flags: 0x5021: operation not permitted
: exit status 1
```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/gxfq7q8jr2lqzjrc3s8dpx5l2rj9h281-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20260302.c581273`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/a6y11wc5m2cfkbrkww5w39n0j9sirlsi-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/zw1ljqixfa5fdlzbh14mf6q2hi9g2p4i-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/a6y11wc5m2cfkbrkww5w39n0j9sirlsi-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/zw1ljqixfa5fdlzbh14mf6q2hi9g2p4i-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/80q89z53d84c3p8w383yhx7i9pnxm5jr-lix-2.93.3/share`
 - nixpkgs: `/nix/store/gxfq7q8jr2lqzjrc3s8dpx5l2rj9h281-source`
```

### Notify maintainers

@vdemeester @AtkinsChang @Chili-Man 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496177
