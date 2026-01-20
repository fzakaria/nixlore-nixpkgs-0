From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu6, icamerasrc: update packages, fix platform-specific hal
Date: Tue, 20 Jan 2026 18:22:03 +0000
Message-ID: <481796.c3774320685@nixpkgs.nixlore.dev>
In-Reply-To: <481796@nixpkgs.nixlore.dev>
References: <481796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481796#issuecomment-3774320685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making wireplumber prefer the MJPEG format makes the "Intel MIPI Camera" device work in Firefox, after allowing Firefox to use pipewire. Maybe something worth adding to the module.

```nix
  services.pipewire.wireplumber.extraConfig = {
    "v4l2-prefer-mjpeg" = {
      "monitor.v4l2.rules" = [
        {
          matches = [
            {
              "device.api" = "v4l2";
              "device.driver" = "v4l2loopback";
            }
          ];

          actions = {
            update-props = {
              "video.format" = "MJPG";
              "media.subtype" = "image";
            };
          };
        }
      ];
    };
  };
```
