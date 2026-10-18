From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: init at 2.0.0
Date: Sun, 18 Oct 2026 20:10:48 +0000
Message-ID: <507097.c6254583315@nixpkgs.nixlore.dev>
In-Reply-To: <507097@nixpkgs.nixlore.dev>
References: <507097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507097#issuecomment-6254583315
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for this module and package, I have been using it in my server to monitor all my podman containers but I had to do some modifications to allow the exporter run as another user, since most of the containers that I run with podman are rootless, so it would be great to have an option to allow the exporter run as another user ;3
> 
> Sorry for the late response, thank you for testing this package.
> 
> Could you expand a bit on what you needed to change to get it working with rootless podman? Does it just need `serviceConfig.User` or is a systemd user service required? If it is non-trivial than maybe a second PR would also be a viable option (to make review easier).

Hi, I did this:

```nix
  systemd.services.prometheus-podman-exporter.serviceConfig.SupplementaryGroups = lib.mkForce [
    "users"
    "podman"
  ];
  systemd.services.prometheus-podman-exporter.serviceConfig.User = lib.mkForce "cats";
  systemd.services.prometheus-podman-exporter.serviceConfig.Group = lib.mkForce "users";
  systemd.services.prometheus-podman-exporter.serviceConfig.DynamicUser = lib.mkForce false;
  systemd.services.prometheus-podman-exporter.serviceConfig.ProtectHome = lib.mkForce false;
  services = {
    prometheus.exporters.podman = {
      enable = true;
      port = ports.podman;
      podmanSocket = "unix:///run/user/1000/podman/podman.sock";
      collector = {
        enableAll = true;
        enhanceMetrics = true;
      };
    };
```

And yes, maybe a second PR to add support for podman sockets running under different users would be fine, with different instances running to track the containers of each uses. This is not my use case, but it may be for someone that shares a server and they run some podman containers in their own users, and the system administrator wants to get metrics of their containers or something like that, but that's too advanced for now, is just an idea and would be a cool feature, but it probably covers less than the 1% of people using NixOS so that is not a priority.
