From: "vanillacake369" <vanillacake369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multipass: failed to open file multipass_root_cert.pem
Date: Mon, 20 Oct 2025 07:38:35 +0000
Message-ID: <439105.c3420929489@nixpkgs.nixlore.dev>
In-Reply-To: <439105@nixpkgs.nixlore.dev>
References: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105#issuecomment-3420929489
X-GitHub-Login: vanillacake369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experienced this issue as well.

My workaround was using overlay & permission on socket & systemd.

1. overlay to set package of NixOS-24_11.
```nix
# Overlay to use stable NixOS 24.11 multipass instead of unstable
# Testing if the stable version (1.14.1) works better than unstable (1.16.1)
{nixos-24_11}: final: prev: let
  # Import nixos-24.11 packages for this system
  stable = import nixos-24_11 {
    inherit (final) system;
    config = final.config;
  };
in {
  # Use stable multipass directly - it doesn't have GUI issues in 24.11
  multipass = stable.multipass.override {
    # Override to ensure it works in WSL environment
  };
}
```
2. 777 on `/run/multipass_socket`
```shell

~/dev/tonys-nix main ⇡1
❯ sudo chmod 777 /run/multipass_socket
[sudo] password for tony:

~/dev/tonys-nix main ⇡1
❯ ls -l /run/multipass_socket
srwxrwxrwx 1 root root 0 Oct 20 15:42 /run/multipass_socket
```
3. configure systemd
```nix
# Ignore isLinux flag, it's just a config.isLinux
  systemd.user.services.multipassd = lib.mkIf isLinux {
    Unit = {
      Description = "Multipass VM manager daemon";
      After = ["network.target"];
    };

    Service = {
      Type = "simple";
      RemainAfterExit = true;
      TimeoutStartSec = 600;
      ExecStart = "${pkgs.multipass}/bin/multipassd";
      Restart = "on-failure";
      RestartSec = 5;
      StandardOutput = "journal";
      StandardError = "journal";
    };

    Install = {
      WantedBy = ["default.target"];
    };
  };


4. /run/multipass_socket to 777 permissions
```shell
~/dev/tonys-nix main ⇡1
❯ sudo chmod 777 /run/multipass_socket
[sudo] password for tony:

~/dev/tonys-nix main ⇡1
❯ ls -l /run/multipass_socket
srwxrwxrwx 1 root root 0 Oct 20 15:42 /run/multipass_socket
```

Finally check multipass launch for verification
```shell
rolnode             Running           xx.xx.xx.xx    Ubuntu 24.04 LTS

∅ /
❯ multipass launch --name managed-node1 -c 2 -m 2G -d 10G
Launched: managed-node1

∅ /                                                                                               42s
❯ multipass shell managed-node1
Welcome to Ubuntu 24.04.3 LTS (GNU/Linux 6.8.0-85-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Mon Oct 20 15:45:45 KST 2025

  System load:  0.12              Processes:             113
  Usage of /:   21.4% of 8.65GB   Users logged in:       0
  Memory usage: 11%               IPv4 address for ens3: xx.xx.xx.xx
  Swap usage:   0%

Expanded Security Maintenance for Applications is not enabled.

14 updates can be applied immediately.
To see these additional updates run: apt list --upgradable

Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status

To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.
Hit:3 http://archive.ubuntu.com/ubuntu noble-updates InRelease
Hit:4 http://archive.ubuntu.com/ubuntu noble-backports InRelease
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
14 packages can be upgraded. Run 'apt list --upgradable' to see them.
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following NEW packages will be installed:
  net-tools
0 upgraded, 1 newly installed, 0 to remove and 14 not upgraded.
Need to get 204 kB of archives.
After this operation, 811 kB of additional disk space will be used.
Get:1 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 net-tools amd64 2.10-0.1ubuntu4.4 [204
Fetched 204 kB in 1s (166 kB/s)
Selecting previously unselected package net-tools.
(Reading database ... 74799 files and directories currently installed.)
Preparing to unpack .../net-tools_2.10-0.1ubuntu4.4_amd64.deb ...
Unpacking net-tools (2.10-0.1ubuntu4.4) ...
Setting up net-tools (2.10-0.1ubuntu4.4) ...
Processing triggers for man-db (2.12.0-4build2) ...
Scanning processes...
Scanning linux images...

Running kernel seems to be up-to-date.

No services need to be restarted.

No containers need to be restarted.

No user sessions are running outdated binaries.

No VM guests are running outdated hypervisor (qemu) binaries on this host.
ens3: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
        inet xx.xx.xx.xx  netmask 255.255.255.0  broadcast xx.xx.xx.xx
        inet6 fe80::5054:ff:fee7:36d0  prefixlen 64  scopeid 0x20<link>
        ether 52:54:00:e7:36:d0  txqueuelen 1000  (Ethernet)
        RX packets 4921  bytes 39167862 (39.1 MB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 3921  bytes 330402 (330.4 KB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

lo: flags=73<UP,LOOPBACK,RUNNING>  mtu 65536
        inet 127.0.0.1  netmask 255.0.0.0
        inet6 ::1  prefixlen 128  scopeid 0x10<host>
        loop  txqueuelen 1000  (Local Loopback)
        RX packets 156  bytes 15748 (15.7 KB)
        RX errors 0  dropped 0  overruns 0  frame 0
        TX packets 156  bytes 15748 (15.7 KB)
        TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

ubuntu@managed-node1:~$ echo "hi"
hi
```
