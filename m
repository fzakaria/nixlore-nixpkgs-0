From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Sun, 01 Feb 2026 23:22:12 +0000
Message-ID: <461327.c3832258691@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3832258691
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to set the dbus implementation to broker; a dbus rule that allows access to systemd's ListUnits seems to be enough. I'm using 25.11 stable on my machine with an overlay to set the beszel package to the one from `master` branch, and the following configuration allows systemd units to be monitored:
```nix
  services.beszel.agent = {
    enable = true;
    environment = {
      BESZEL_AGENT_KEY = "placeholder for public key";
      BESZEL_AGENT_TOKEN_FILE = "/path/to/my/token";
    };
  };
  users.users.beszel-agent = {
    isSystemUser = true;
    group = "beszel-agent";
  };
  users.groups.beszel-agent = {};
  services.dbus.packages = [
    (pkgs.stdenv.mkDerivation {
      pname = "beszel-agent-dbus-rules";
      version = "0.0.0";

      phases = ["installPhase"];

      ruleFile = pkgs.writeText "beszel-agent.conf" ''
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
      '';

      installPhase = ''
        mkdir -p "$out"/etc/dbus-1/system.d
        cp "$ruleFile" "$out"/etc/dbus-1/system.d
      '';
    })
  ];
```
The dbus rule was inspired by the troubleshooting step suggested here: https://beszel.dev/guide/systemd#services-not-appearing

This does require adding a new system user/group, otherwise the dbus rule will not be applied correctly.
