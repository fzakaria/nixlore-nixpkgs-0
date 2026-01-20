From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu6, icamerasrc: update packages, fix platform-specific hal
Date: Tue, 20 Jan 2026 14:08:06 +0000
Message-ID: <481796.c3773064600@nixpkgs.nixlore.dev>
In-Reply-To: <481796@nixpkgs.nixlore.dev>
References: <481796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481796#issuecomment-3773064600
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the `Device or resource busy` error occur because multiple subsystems were trying to use the device at the same time, namely pipewire and v4l, i.e. a app is trying to access the device via the v4l-relay while pipewire is locking it for some wayland native app. I explicitly disabled the monitor in pipewire via

```
services.pipewire.wireplumber.extraConfig."disable-v4l2-monitor" = {
    "wireplumber.profiles" = {
      "main" = {
        "monitor.v4l2" = "disabled";
      };
    };
  };
```

However I don't know how to verify if that even did anything.
  
I also forbid firefox and chrome to use the webcam via pipewire directly, instead they have to fall back to v4l. Firefox: `"media.webrtc.camera.allow-pipewire" = false;` , chrome: `"enable-webrtc-pipewire-camera" = false;` .
