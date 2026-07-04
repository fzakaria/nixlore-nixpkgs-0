From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iwd: privileged group
Date: Sat, 04 Jul 2026 05:14:13 +0000
Message-ID: <538306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538306
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, should iwd be set up with some group that will be allowed to use it? That does not appear to be the case at the moment, which means either only `root` or the `wheel` group (okay, besides this one) can use it.

Workaround:
```nix
    services.dbus.packages = [
      (pkgs.writeTextDir "share/dbus-1/system.d/99-iwd-group.conf" ''
        <!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
         "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
        <busconfig>
          <policy group="users">
            <allow send_destination="net.connman.iwd"/>
          </policy>
        </busconfig>
      '')
    ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/538306
