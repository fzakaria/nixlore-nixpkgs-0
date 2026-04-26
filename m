From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Sun, 26 Apr 2026 12:57:41 +0000
Message-ID: <502388.c4322075421@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#issuecomment-4322075421
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can i use this with [SMLIGHT](https://smlight.tech/global/slzbmr5) network based thread radio? 

Currently I am using [this](https://github.com/ownbee/hass-otbr-docker) project to setup OTBR as follows:

```
virtualisation.oci-containers.containers.openthread_border_router = {
    image = "ghcr.io/ownbee/hass-otbr-docker:0c7bc03";

    extraOptions = [
      "--network=host"
      "--privileged"
      "--cap-add=SYS_ADMIN"
      "--cap-add=NET_ADMIN"
      "--device=/dev/net/tun:/dev/net/tun"
    ];

    environment = {
      DEVICE = "/tmp/ttyOTBR";
      NETWORK_DEVICE = "192.168.1.2:7638"; 
      BACKBONE_IF = "vlan2br";
      BAUDRATE = "460800";
      OTBR_REST_PORT = "8151";
      OTBR_REST_LISTEN_PORT = "8151";
      OTBR_WEB_PORT = "8152";
      OTBR_LOG_LEVEL = "info";
      FLOW_CONTROL = "0";
      NAT64 = "1";
      AUTOFLASH_FIRMWARE = "0";
      OTBR_ENABLE = "1";
      FIREWALL = "1";
    };

    volumes = [
      "/var/lib/hass-otbr:/data/thread"
      "/etc/localtime:/etc/localtime:ro"
    ];

    autoStart = true;
  };
```
