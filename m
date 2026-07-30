From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: graphical corruption on unstable
Date: Thu, 30 Jul 2026 22:31:55 +0000
Message-ID: <547568.c5136942248@nixpkgs.nixlore.dev>
In-Reply-To: <547568@nixpkgs.nixlore.dev>
References: <547568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547568#issuecomment-5136942248
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No dice, I'm seeing corruption on the non-open driver as well. I'm still reluctant to call this a hardware issue because this only happens in firefox, and only since 153.

For completeness, and not necessarily to turn this into a support thread, posting relevant parts of my config as well when you mentioned the rendering/compositing pipeline. Let me know if you'd like any other information that could help here.

```
      hardware.graphics.enable = true;
      hardware.graphics.enable32Bit = true;
      services.xserver.videoDrivers = [ "nvidia" ];
      # tried both true and false
      hardware.nvidia.open = true;
      hardware.nvidia.branch = "latest";

        services.xserver.enable = true;
        services.displayManager.plasma-login-manager.enable = true;
        services.desktopManager.plasma6.enable = true;
```
