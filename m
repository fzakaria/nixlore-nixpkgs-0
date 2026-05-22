From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: systemd stage 1 does not support Yubikeys yet
Date: Fri, 22 May 2026 22:57:58 +0000
Message-ID: <513332.c4523218414@nixpkgs.nixlore.dev>
In-Reply-To: <513332@nixpkgs.nixlore.dev>
References: <513332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513332#issuecomment-4523218414
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving this here in case anyone stumbles upon this (e.g. by googling the old error message)
I have successfully switched to systemd-based stage 1 with this config
```nix
  boot.initrd = {
    luks = {
      devices."cryptroot" = {
        device = "/dev/disk/by-label/cryptroot";
        # NOTE: Make sure you enroll FIDO2 token with
        #   sudo systemd-cryptenroll --fido2-device=auto <luks-device>
        crypttabExtraOpts = [ "fido2-device=auto" ];
      };
    };
  };
```
and it was relatively painless and straightforward. A few caveats though:
1. Using a FIDO2 token through systemd-cryptenroll enforces user-presence. This means that the token needs to be touched to continue boot/decryption
    > Note: There is a `--fido2-with-user-presence=` option which you can set to false. As far as I can tell it's pretty much useless.
    > See https://github.com/Yubico/libfido2/issues/237 for more details.
2. When the token does not appear within 30s, systemd falls back and asks for the passphrase instead
    > Note: 30s is the default, this can be configured via the `token-timeout` property in crypttab  (e.g. via `crypttabExtraOpts`)
    > `token-timeout` is only relevant for the token appearing, not for unlocking via the token
    > See https://github.com/systemd/systemd/pull/20970/ and [man page](https://github.com/systemd/systemd/blob/d84d17853e120d2074d7f1a973fc965c6f7200f9/man/crypttab.xml#L965) for more details.
3. When the token is present, there is no fallback to password-based decryption
    > Also see https://github.com/systemd/systemd/issues/19872

I often access my PC remotely (incl. reboots) so I "need" some way of decrypting remotely. With my previous setup (which was based on https://github.com/sgillespie/nixos-yubikey-luks) my PC automatically decrypted without any interaction if the Yubikey was plugged in. To ensure I could reboot remotely I simply left the Yubikey plugged in most of the time.

In hindsight this might not have been the best idea, but it worked. Anyways, because of issue 1. from above this setup no longer works (which in terms of security might be an improvement) and I am currently looking for a new way to achieve what I had before.

Right now, I am trying to use a SSH server in initrd to trigger the decryption, but so far I did not get it working. My current issue is that I can't get a password prompt via SSH when my Yubikey is plugged in (issue 3. from above) and I've yet to find a solution.

I have stumbled upon various posts by @ElvishJerricco incl. [this one](https://discourse.nixos.org/t/migrating-to-boot-initrd-systemd-and-debugging-stage-1-systemd-services/54444) where they mention using `systemd-tty-ask-password-agent` and `systemctl default`, but neither of these has worked within my SSH session when my Yubikey is plugged in. Do you have another idea perhaps?

~~I'll try adding `cryptsetup` to initrd and simply using `cryptsetup open` next, but apart from that I'm currently out of ideas.
I will edit this post with an update once I've tried that.~~

Update: Manually running `cryptsetup open` works. To enable ssh and cryptsetup I use the following in addition to the snippet above
```nix
boot.initrd = {
    # luks config from above...

    # Kernel module for network in initrd; acquired with
    #   lspci -v | grep -iA8 'network\|ethernet'
    availableKernelModules = [ "r8169" ];
    # Enable SSH server in initramfs to allow remote unlocking
    # For more details see: https://wiki.nixos.org/wiki/Remote_disk_unlocking
    network = {
      enable = true;
      flushBeforeStage2 = true;
      ssh = {
        enable = true;
        port = 22;
        # We allow the same keys we also allow for "normal" user
        # NOTE: This depends on user(name); approach from https://discourse.nixos.org/t/early-boot-remote-decryption/16146 looks smarter
        # NOTE: It is also possible to limit which command(s) can be run (by which key) 
        authorizedKeys = config.users.users.<user>.openssh.authorizedKeys.keys;
        # Needs to be generated manually with
        #   sudo mkdir -p /etc/secrets/initrd
        #   sudo ssh-keygen -t ed25519 -N "" -f /etc/secrets/initrd/ssh_host_ed25519_key
        # TODO: Use sops here to avoid manual generation
        # NOTE: This key will be stored unencrypted in initramfs which probably is not the best idea
        #       Secure boot at least protects against initramfs tampering though
        hostKeys = [ "/etc/secrets/initrd/ssh_host_ed25519_key" ];
      };
    };
    # Add cryptsetup to open cryptroot manually via ssh even when Yubikey is plugged in
    # TODO: Reevaluate once https://github.com/systemd/systemd/issues/19872 is closed
    systemd.initrdBin = [ pkgs.cryptsetup ];
    # Enable DHCP and RA on wired network(s); For valid config options see
    #  https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html
    # NOTE: You might not need this if you use networking.* options to configure you interfac(es); i use networkmanager
    systemd.network.networks."10-ethernet" = {
      matchConfig.Type = "ether"; # Matching on type is more robust than name
      networkConfig.DHCP = "yes";
      networkConfig.IPv6AcceptRA = true;
    };
  };
```
