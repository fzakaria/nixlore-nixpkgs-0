From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.ly: adapt test to new user selection login
Date: Sun, 09 Nov 2025 08:46:49 +0000
Message-ID: <455191.rc2507716719@nixpkgs.nixlore.dev>
In-Reply-To: <455191.rc2507019157@nixpkgs.nixlore.dev>
References: <455191@nixpkgs.nixlore.dev> <455191.rc2507019157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455191#discussion_r2507716719
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -22,6 +22,13 @@ in
> [...]
>        services.xserver.windowManager.icewm.enable = true;
> +      # FIXME: workaround for aarch64-linux, /dev/dri/card0 race condition
> +      # found the fix from https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1530992582
> +      services.udev.extraRules = ''
> +        ACTION=="add", SUBSYSTEM=="drm", KERNEL=="card0", TAG+="systemd"
> +      '';
> +      systemd.services.display-manager.wants = [ "dev-dri-card0.device" ];
> +      systemd.services.display-manager.after = [ "dev-dri-card0.device" ];

I allowed myself to be nerdsniped by this. The issue with the test is not a race condition between the device becoming available an X starting and as such using a `.device` unit does not help here. The actual race condition is between systemd/udev updating ownership/permissions on the device and starting X.

I have no idea whether there is a proper synchronisation point to wait for the setup of permissions, but adding
```python
machine.wait_until_succeeds("getfacl /dev/dri/card0 | grep video")
```
to the beginning of the test sequence seems to do the trick. The udev-rule and the `.device`-unit are not required. I added the line before 
```python
machine.wait_until_tty_matches("1", "password")
```
for readability, but anywhere before 
```python
machine.send_key("ret")
```
should do.
