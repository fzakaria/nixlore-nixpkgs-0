From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vagrant: Fails to package box with libvirt
Date: Wed, 12 Nov 2025 22:01:59 +0000
Message-ID: <461061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461061
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Vagrant fails when i try to export my box, the box itself works well

### Steps to reproduce

Paste the following into a vagrantfile, run `vagrant up`, run `vagrant package --output ./filename.box`
Requires libvirtd to be enabled
```
Vagrant.configure("2") do |config|
  config.vm.box = "failfish/precise64"
  config.vm.box_version = "1.0.4"
  config.vm.hostname = "pg84"
  config.vm.network "private_network", ip: "192.168.56.84"

  config.vm.provider :libvirt do |libvirt|
    libvirt.driver = "kvm"
    libvirt.memory = 1024
    libvirt.cpus = 1
    libvirt.disk_bus = "virtio"
    libvirt.nic_model_type = "virtio"
  end

  config.vm.provision "shell", inline: <<-SHELL
    export DEBIAN_FRONTEND=noninteractive
    sudo sh -c 'echo "deb http://old-releases.ubuntu.com/ubuntu/ precise main universe" > /etc/apt/sources.list'
    sudo apt-get update
    sudo apt-get install -y wget ca-certificates debconf-utils

    echo "postgresql-common postgresql-common/obsolete-major error" | sudo debconf-set-selections

    sudo apt-get install -y postgresql-8.4

    sudo dpkg --configure -a

    sudo service postgresql status
  SHELL
end
```
### Expected behaviour

Vagrant should export a .box file

### Screenshots

_No response_

### Relevant log output
```console
❯ vagrant package --output ./sf-legacy-postgresql84.box
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
Ignoring debug-1.9.2 because its extensions are not built. Try: gem pristine debug --version 1.9.2
Ignoring racc-1.7.3 because its extensions are not built. Try: gem pristine racc --version 1.7.3
Ignoring rbs-3.4.0 because its extensions are not built. Try: gem pristine rbs --version 3.4.0
[fog][WARNING] Unrecognized arguments: libvirt_ip_command
==> default: Packaging domain...
==> default: Downloading vagrant_postgresql-8.4_1_default.img to /home/leha44581/.vagrant.d/tmp/vagrant-package-20251113-247756-ukecew/box.img
==> default: Image has backing image, copying image and rebasing ...
/nix/store/zjqxqnd3c9dcpwxgn1j36myhxx35dw2z-vagrant-2.4.3/lib/ruby/gems/3.3.0/gems/vagrant-libvirt-0.12.2/lib/vagrant-libvirt/action/package_domain.rb:153:in ``': No such file or directory - virt-sysprep (Errno::ENOENT)
```
### Additional context

I am not experienced at all with vagrant, so there's a good chance that i just have no idea what im doing

### System metadata

fetching path input 'path:/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/vq4rhcvzirkrdqpjbvza22ifnp6q444w-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/m6k74jfgvy3k8w4z8qdhpxw003534245-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/c88yrfvfd7a4z9irkch1c2y0smc65pr3-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/vq4rhcvzirkrdqpjbvza22ifnp6q444w-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/m6k74jfgvy3k8w4z8qdhpxw003534245-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/c88yrfvfd7a4z9irkch1c2y0smc65pr3-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ayb0kxl9hkzrpb8pr9rqh8z6365l7x5i-lix-2.91.3/share`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`

### Notify maintainers

@tylerjl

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461061
