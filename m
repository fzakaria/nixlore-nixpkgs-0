From: "CoderThomasB" <CoderThomasB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Thu, 03 Dec 2026 05:13:25 +0000
Message-ID: <587731.c7368507431@nixpkgs.nixlore.dev>
In-Reply-To: <587731@nixpkgs.nixlore.dev>
References: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731#issuecomment-7368507431
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the reporter of the issue on the GNOME side with https://gitlab.gnome.org/GNOME/mutter/-/work_items/5204

I can confirm that this issue appears to be the same and that removing my custom patch and using the patch from nixpkgs, I will continue having a working mutter.

Everyone that did experience this issue seams to share the common point of using legacy NVIDIA drivers. Here's my nvidia config from nixos, if anyone wants more data points to find a patten.

```
  hardware.nvidia = {
    powerManagement.enable = true;

    # Using a GTK 1060
    open = false;

    # GTK 1060 needs legacy drivers :(
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };
```

Graphics card:
```
01:00.0 VGA compatible controller: NVIDIA Corporation GP106 [GeForce GTX 1060 6GB] (rev a1)
```
