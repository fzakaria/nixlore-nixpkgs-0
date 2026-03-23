From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katana-usb-audio: init at unstable-2026-03-20; nixos/katana-usb-audio: init
Date: Mon, 23 Mar 2026 20:23:52 +0000
Message-ID: <501771.rc2977396959@nixpkgs.nixlore.dev>
In-Reply-To: <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev> <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771#discussion_r2977396959
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/katana-usb-audio/default.nix b/pkgs/os-specific/linux/katana-usb-audio/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      volume control and audio playback for this device.
> +    '';
> +    homepage = "https://github.com/mrworf/katana-usb-audio";
> +    license = licenses.gpl2Only;
> +    maintainers = [ maintainers.Svenum ];
> +    platforms = platforms.linux;
> +    broken = kernel.kernelOlder "5.15";
> +  };

Use of `with lib;` is strongly discouraged nowadays.

```suggestion
  meta = {
    description = "Linux kernel driver for the SoundBlaster X Katana USB soundbar";
    longDescription = ''
      Replaces the generic snd-usb-audio driver for Creative Labs SoundBlaster X
      Katana (USB) with a custom ALSA/USB kernel module that correctly handles
      volume control and audio playback for this device.
    '';
    homepage = "https://github.com/mrworf/katana-usb-audio";
    license = lib.licenses.gpl2Only;
    maintainers = [ lib.maintainers.Svenum ];
    platforms = lib.platforms.linux;
    broken = kernel.kernelOlder "5.15";
  };
```
