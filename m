From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Tue, 21 Apr 2026 20:14:59 +0000
Message-ID: <502388.c4291490155@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#issuecomment-4291490155
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get this to work with my homeassistant ZBT2 with the latest thread firmware, which I've seen other people here get working so I know it must be an issue in my config but not sure what, haven't had any luck tracking down the issue anywhere so far does anyone know?
Seems like the agent doesn't run properly then the web service can't form a network as it says daemon not running as above users have posted yet my agent seems to be giving different errors.


```
Apr 21 18:33:12 ratatoskr systemd[1]: Started OpenThread Border Router Agent.
Apr 21 18:33:12 ratatoskr otbr-agent[7028]:
[NOTE]-AGENT---: Backbone interface: enp3s0
Apr 21 18:33:12 ratatoskr otbr-agent[7028]: otbr-agent[7028]: 49d.17:10:00.549 [C] P-SpinelDrive-: Software reset co-processor successfully
Apr 21 18:33:12 ratatoskr otbr-agent[7028]:
49d.17:10:00.549 [C] P-SpinelDrive-: Software reset co-processor successfully
Apr 21 18:33:12 ratatoskr otbr-agent[7028]: otbr-agent[7028]: 00:00:00.030 [W] P-Netif-------: Failed to process request#2: No such process
Apr 21 18:33:12 ratatoskr otbr-agent[7028]:
00:00:00.030 [W] P-Netif-------: Failed to process request#2: No such process
```


```nix

  services.openthread-border-router = {
    enable = true;
    backboneInterfaces = [ "enp3s0" ];
    radio = {
      device = "/dev/serial/by-id/usb-Nabu_Casa_ZBT-2_DCB4D90C2D44-if00";
      baudRate = 460800;
      flowControl = false;
    };
    web = {
      enable = true;
      listenAddress = "0.0.0.0";
      listenPort = 8082;
    };
    rest.listenPort = 8081;
  };
 
  ```

Also as an FYI the wiki has incorrect option for backboneInterface when it should be backboneInterfaces with an array, otherwise thats a superb resource thank you for publishing that.
