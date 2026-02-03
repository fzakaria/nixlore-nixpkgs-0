From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Tue, 03 Feb 2026 00:21:38 +0000
Message-ID: <461327.c3837989738@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3837989738
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great points, I hadn't even thought of `DynamicUser` working just fine with a specified static user but also [implicitly enabling a number of other secure options.](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=)

I think you're right, adding a dbus rule would be best.

Would this make sense to do more simply with `pkgs.writeTextDir` instead of `mkDerivation`?
```
services.dbus.packages = [
  (pkgs.writeTextDir "share/dbus-1/system.d/beszel-agent.conf" ''
    <?xml version="1.0" encoding="UTF-8"?> <!-- -*- XML -*- -->

    <!DOCTYPE busconfig PUBLIC
              "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
              "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">

    <busconfig>
      <policy user="beszel-agent">
        <allow
          send_destination="org.freedesktop.systemd1"
          send_type="method_call"
          send_path="/org/freedesktop/systemd1"
          send_member="org.freedesktop.systemd1.Manager.ListUnits"
        />
      </policy>
    </busconfig>
  '')
];
```
