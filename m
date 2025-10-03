From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt-dbus: init at 1.4.1
Date: Fri, 03 Oct 2025 17:15:38 +0000
Message-ID: <447197.c3366531335@nixpkgs.nixlore.dev>
In-Reply-To: <447197@nixpkgs.nixlore.dev>
References: <447197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447197#issuecomment-3366531335
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> although i am unsure on how to test this properly 😅

If you have a system with libvirt enabled, you can add this:

```nix
{
  environment.systemPackages = [ pkgs.libvirt-dbus ];
  systemd.packages = [ pkgs.libvirt-dbus ];

  users = {
    users.libvirtdbus = {
      isSystemUser = true;
      group = "libvirtdbus";
      description = "Libvirt D-Bus bridge";
    };
    groups.libvirtdbus = { };
  };
}
```

Then play around with it using `busctl`. For example `busctl introspect org.libvirt /org/libvirt/QEMU/domain` as root (unprivileged users aren't allowed to access it)
