From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Mon, 02 Feb 2026 00:31:13 +0000
Message-ID: <461327.c3832374267@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3832374267
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simply turned off `DynamicUser` and added the `messagebus` group to get this working on my end.

```
  users.groups.beszel-agent = {};
  users.users.beszel-agent = {
    isSystemUser = true;
    group = "beszel-agent";
  };

  systemd.services.beszel-agent.serviceConfig = {
    DynamicUser = lib.mkForce false;
    SupplementaryGroups =
      ["messagebus"]
      ++ lib.optionals config.virtualisation.docker.enable ["docker"];
  };
```

Seems like changing `services.dbus.implementation` in this module could be a bit of a gotcha for users just updating their channels/flake.lock and then finding that they need to remediate a bunch of active system services being disconnected (probably by just rebooting) when they were just expecting to update their packages.

I think going from DynamicUser to a system user and then adding either `messagebus` group or dbus rule is the simplest, lowest-friction option that achieves the desired outcome here.
