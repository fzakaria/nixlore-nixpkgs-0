From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-panel: no icon in tasklist
Date: Thu, 13 Nov 2025 12:39:00 +0000
Message-ID: <461224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461224
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After the staging-next 2025-11-02 merge (which contains a GNOME 49 bump), the tasklist plugin in xfce4-panel no longer shows icons for me in Xfce X11 session.

https://github.com/user-attachments/assets/ae7caa84-99c4-4f3b-95e0-4f84a6cbba6b

`xfce4-panel -q; xfce4-panel` shows these warnings but I believe xfce4-panel is already wrapped.
```
(xfce4-panel:9713): Gtk-WARNING **: 20:22:06.850: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
```
### Steps to reproduce

Start the following VM on 1b0090a49387aa976b25877614820644b68df07a, login with `test`/`test`:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/1b0090a49387aa976b25877614820644b68df07a";
  outputs = inputs@{ self, nixpkgs }: {
    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, ... }: {
          imports = [ "${inputs.nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix" ];
          services.xserver = {
            enable = true;
            desktopManager.xfce.enable = true;
          };
          users.users.test = {
            isNormalUser = true;
            uid = 1000;
            extraGroups = [ "wheel" "networkmanager" ];
            password = "test";
          };
          virtualisation = {
            qemu.options = [ "-device intel-hda -device hda-duplex" ];
            memorySize = 2048;
            diskSize = 8192;
          };
          system.stateVersion = "25.05";
        })
      ];
    };
    packages.x86_64-linux.default = self.nixosConfigurations.vm.config.system.build.vm;
    apps.x86_64-linux.default = {
      type = "app";
      program = "${self.packages.x86_64-linux.default}/bin/run-nixos-vm";
    };
  };
}
```
### Expected behaviour

See screenshots below.

### Screenshots

Expected:

https://github.com/user-attachments/assets/127b3ae3-dbcc-49e7-9470-f1f43464803a

### System metadata

Nixpkgs 1b0090a49387aa976b25877614820644b68df07a.

### Notify maintainers

@NixOS/xfce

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461224
